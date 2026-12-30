# Cake Baker Architecture

Cake Baker is a Flutter idle/incremental game about baking and selling cakes.
This document describes how the code is organized, how state flows through the
app, and how the main game systems work.

## High-Level Overview

The app is a single-page Flutter application using `provider` for dependency
injection and `ValueNotifier`/`ChangeNotifier` for reactive state. Game logic
runs on a fixed 100 ms timer inside a central controller, while widgets observe
reactive repositories through thin viewmodels.

The layers are:

1. **UI** (`lib/ui/`) — screens, panels, reusable widgets, and theming.
2. **Viewmodels** (`lib/viewmodels/`) — narrow, read-only views over the
   controller's repositories plus action methods for the UI.
3. **Core / Domain** (`lib/core/`) — the game controller, domain models, pure
   game logic, repositories, and static default save data.
4. **Utilities** (`lib/utils/`) — reactive notifier helpers, math, formatting,
   image decoding, and geometry helpers.

```
Widgets (lib/ui)
   │  read ValueListenables, call action methods
   ▼
Viewmodels (lib/viewmodels)
   │  delegate to controller / repositories
   ▼
CakeBakerLogicController (lib/core/cake_baker_controller.dart)
   │  tick loop + game actions
   ▼
Repositories (ValueNotifier state)  ◄──►  Pure logic (lib/core/logic)
   │
   ▼
Models + Save defaults (lib/core/item, order, save, upgrade)
```

Dependency direction is one-way: UI depends on viewmodels and theme; viewmodels
and the controller depend on core; core logic depends only on models and
utilities. Pure logic classes (`Economy`, `Oven`, `Order`) are stateless static
functions and do not touch repositories or widgets.

## Entry Point and Dependency Injection

`lib/main.dart` bootstraps the app:

1. Loads the fallback "missing" themed image.
2. Creates providers via `MultiProvider`:
   - `Provider<StateRepository>` — owns the item, oven, order, and upgrade
     repositories.
   - `ChangeNotifierProvider<ScreenManager>` — current screen navigation state.
   - `ChangeNotifierProvider<ThemeManager>` — current theme and themed images.
   - `ProxyProvider2<StateRepository, ScreenManager, CakeBakerLogicController>`
     — the central game controller; constructed once with `decimalScale = 2`.
   - `ProxyProvider<CakeBakerLogicController, KitchenViewmodel>`
   - `ProxyProvider<CakeBakerLogicController, IngredientShopViewmodel>`
3. Renders `CakeBakerApp`, which wraps `MaterialApp` (home: `ScreenHost`) in
   `ScaledViewport` and `AppThemeProvider`.

`ScaledViewport` lays the game out in a fixed 2000 × 1280 logical space and
uniformly scales it to fit any window, preserving the layout across platforms.

## State Management and Repositories

All game state lives in repositories under `lib/core/repository/`, using
`ValueNotifier` so both the game loop and Flutter widgets can listen to changes.

### `StateRepository`

Aggregates the other repositories:

- `ItemRepository` — `items: ValueNotifier<List<Item>>`, seeded from
  `Save.defaultItems`. Exposes derived notifiers:
  - `money` — the single `Money` item.
  - `cakes` — `Map<int, Cake>` keyed by cake tier.
  - `ingredients` — list of all `Ingredient` items.
- `OvenRepository` — depends on item repo's `items` and `ingredients` notifiers.
  Holds `ovenState`, `bakeTime`, and derived notifiers:
  - `canBakeCurrentCake` — combines ingredients + oven state, checks whether
    the selected cake's requirements are met and the oven is idle.
  - `currentCakeSalePrice` — combines items + oven state, computes the sale
    price for the currently selected cake.
- `OrderRepository` — holds `customerSatisfaction`, `orderCakeConfigs`,
  `orders`, `newOrderTimers` (per-tier countdown before an order appears),
  `isFirstOrder`, `randomConfig`, and the derived
  `remainingTimeUntilNextOrder` (minimum pending timer).
- `UpgradeRepository` — holds `upgrades: ValueNotifier<List<Upgrade>>` (initially
  empty), with getters and update methods keyed by `upgradeId`. Exposed on the
  controller as `upgradeRepository`, but not yet used by gameplay or UI.

### Reactive helper notifiers (`lib/utils/`)

- `DerivedValueNotifier<T, R>` — derives a read-only `ValueNotifier<R>` from a
  source notifier via a selector, only notifying when the result changes.
- `CombinedValueNotifier<A, B>` — combines two notifiers into a tuple notifier.
  Used by `OvenRepository` as input to derived computation.

Note: repositories expose both `ValueNotifier`s (for UI listening) and plain
getter/setter methods (used by the controller).

## Game Loop

`CakeBakerLogicController` owns the simulation:

- Starts a `Timer.periodic` at `tickRate = 100 ms` when the app lifecycle state
  is `resumed`, and stops it when backgrounded via `AppLifecycleListener`.
- Uses a `Stopwatch` to compute actual delta time `dt`, though the current
  update pipeline passes the fixed `tickRate` to individual logic calls.
- `update(dt)` runs, in order:
  1. `tickOven()` — advances baking progress; on completion adds one cake of
     the baked tier to inventory.
  2. `tickOrderCreationTimers()` — for cakes that exist in inventory and have
     no pending order timer, probabilistically selects a tier and creates a
     wait-time timer (first order has zero wait).
  3. `tickOrderCreate()` — decrements pending timers; when a timer expires,
     generates a `CakeOrder` and adds it to `orders`.
  4. `tickOrderCreationTimers()` — runs again after order creation.
  5. `tickOrderTimer()` — decrements all active orders' remaining time; expired
     orders are removed and reduce customer satisfaction.

### Player Actions on the Controller

- `bakeCake()` — validates `Oven.canBake`, subtracts ingredient requirements,
  and starts baking the selected cake.
- `buyIngredient(itemId)` — applies `Economy.buyIngredient` (affordability,
  price growth, price accountability) and updates money + ingredient.
- `setSelectedCake(tier)` — clamps selection to available cake tiers.
- `fulfillOrder(order)` — checks inventory, removes the order, deducts cakes,
  adds money, and updates customer satisfaction.

Viewmodels expose these as simple methods for their screens:
`KitchenViewmodel` (`bake`, `setSelectedCake`, `fulfillOrder`, plus getters for
items, cakes, ingredients, oven state, orders, satisfaction, sale price) and
`IngredientShopViewmodel` (`buyIngredient`, items, ingredients, money).

## Domain Model

### Items (`lib/core/item/item.dart`)

`Item` is a `sealed` class with three final subclasses:

- `Ingredient` — inventory amount, current `price`, `total`/`increment`/`increaseSlope`
  and optional `fastPriceGrowthMultiplier` for price growth, plus maps
  `cakeRequirements` (tier → amount needed) and `cakeSalePriceAccountability`
  (tier → sale-price share).
- `Cake` — `tier` and `baseSalePrice`.
- `Money` — the player's currency.

All numeric gameplay values use `Decimal` for exact arithmetic.

### Economy (`lib/core/logic/economy.dart`)

Pure static functions:

- `buyIngredient` — checks affordability, grows the ingredient price, updates
  cake sale-price accountability, and returns the money/ingredient pair.
- `applyIngredientPriceGrowth` — increases price linearly with optional fast
  growth multiplier and rounds to `decimalScale`.
- `applyCakeSalePriceAccountability` — redistributes ingredient price increases
  across cake tiers proportionally.
- `calculateFullCakePrice` — base cake price plus the accountability shares of
  all ingredients.

### Oven (`lib/core/logic/oven.dart`, `lib/core/oven_state.dart`)

`OvenState` is an immutable snapshot (`selectedCake`, nullable
`currentlyBakingCake`, `ovenProgress`). `Oven` contains static functions:

- `tickOven` — advances progress by `tickRate / bakeTime`; returns updated state
  and the cake tier that just finished, if any.
- `canBake` / `subtractCakeRequirements` — recipe validation and ingredient
  consumption against `cakeRequirements`.

### Orders (`lib/core/logic/order.dart`, `lib/core/order/`, `lib/core/repository/order_repository.dart`)

Order configuration is data-driven by `OrderCakeConfig` per cake tier
(allocation time, sale-price range, max amount, wait times, satisfaction gains
and losses) and a global `RandomConfig` (min/max weight and bias).

Key concepts:

- Customer satisfaction (1–100) maps to a random weight via `mapDoubleBiased`.
- Weighted random helpers in `lib/utils/math.dart` select cake tiers, order
  amounts, price modifiers, wait times, and satisfaction changes.
- `Order.selectCakeTier`, `calculateWaitTime`, `createOrder`,
  `tickOrderCreate`, `updateOrder`, and satisfaction calculators are all pure
  static functions. `tickOrderCreate` returns a sealed `TickOrderCreateResult`
  (`TimerResult` or `CakeOrderResult`).

### Upgrades (`lib/core/upgrade/`)

An upgrade system exists as a partially integrated domain model, with a
repository wired into `StateRepository` and the controller but not yet connected
to purchase actions or UI:

- `Upgrade<T>` — upgradeId, name, price, cakeTier, level, and typed
  functionality.
- `UpgradeFunctionality<T>` — sealed base with part files for:
  - `EffectFunctionality` — direct gameplay effects.
  - `PriceGrowthFunctionality` / `LinearPriceGrowthFunctionality` — price and
    tier progression formulas.
  - `PriceGrowthAndEffectFunctionality` — composition of effect + price growth.
- `executeFunctionality` returns an updated `(functionality, Upgrade)`, with
  composition order documented as level → direct effect → price growth.

`UpgradeRepository` (`lib/core/repository/upgrade_repository.dart`) stores
upgrades in a list keyed by `upgradeId`. There are no default upgrades in
`Save.dart`, `buyUpgrade` is not implemented, and upgrade shop buttons are
placeholders.

## Persistence / Save Data

There is no real persistence yet. `lib/core/save/Save.dart` holds static default
data:

- `defaultItems` — starting ingredient/cake/money definitions (note the initial
  money amount is very large, intended for development/testing).
- `orderCakeConfigs` — tuning for tiers 1–3.
- `randomConfig` — global random weight settings.

Repositories initialize their notifiers from these defaults at startup.

## UI Architecture

### Screens and navigation

`ScreenManager` is a `ChangeNotifier` holding the current `CakeBakerScreen`
enum (`menuScreen`, `kitchenScreen`, `ingredientShopScreen`), initially
`kitchenScreen`. `ScreenHost` watches the controller's screen manager and
switches between `MenuScreen`, `KitchenScreen`, and `IngredientShopScreen`.

- **`KitchenScreen`** — layout with top item inventory row and four panels:
  - `OvenPanel` — bake progress, bake button, navigation to ingredient shop.
  - `RecipePanel` — recipe requirements and selected-cake selector.
  - `OrdersPanel` — pending orders with countdown and fulfill actions.
  - `InfoPanel` — customer satisfaction, current sale price, upgrade-shop
    placeholder button.
- **`IngredientShopScreen`** — buyable ingredient list showing price, owned
  amount and buy button; navigation back to the kitchen.
- **`MenuScreen`** — Play and (on desktop/mobile) Quit buttons.

Screens bind to viewmodels with `context.watch` and rebuild specific panels
using `ListenableBuilder` / `ValueListenableBuilder` over merged notifiers, so
only affected widgets rebuild on state changes.

### Theme system

Theming is custom and image-based:

- `AppTheme` contains button themes, container themes, spacing, sizes,
  padding, typography, progress-bar/scrollbar themes, colors, and an
  `imageMap` of pre-decoded `ui.Image`s.
- `AppThemes.defaultTheme` defines the default styling values.
- `ThemeManager` (a `ChangeNotifier`) loads all images listed in
  `AppThemes.defaultBaseImages` asynchronously, decodes them once, and updates
  the active theme's image map.
- `AppThemeProvider` is an `InheritedNotifier<ThemeManager>` exposing the
  active `AppTheme` via `AppThemeProvider.of(context)`.
- Shared widgets (`ThemableButton`, `ThemableContainer`, `ThemableImage`,
  `ThemableProgressbar`, `ThemableScrollView`, `Background`) read the theme
  instead of hardcoding styles. Images are referenced by string `imageId`
  matching asset names in `assets/images/`.

## Platform and Assets

- Standard Flutter platform folders (`android/`, `ios/`, `linux/`, `macos/`,
  `web/`, `windows/`).
- Assets: `assets/images/` contains item and UI images; `fonts/` contains the
  `VCR OSD MONO` pixel font.
- Dependencies: `provider`, `decimal`, `collection`, `material_ui`,
  `flutter_test`, `flutter_lints`.
- The `.widget_preview/` directory is Flutter widget-preview scaffolding, not
  part of the app.

## Current Limitations and Extension Points

- **No save/load or persistence** — `Save.dart` only supplies defaults.
- **Upgrade system not integrated** — domain types and `UpgradeRepository`
  exist, but there is no default upgrade data, purchase flow, or upgrade shop
  screen.
- **Fixed-tick logic** — the loop computes `dt` but passes the fixed `tickRate`
  to logic; pause/resume relies on cancelling the timer.
- **Order IDs** are random 5-digit values and could collide.
- **Adding a new ingredient/cake** requires updating `Save.defaultItems`, the
  image asset list in `AppThemes.names`, and possibly `orderCakeConfigs`.
- **Adding a new screen** requires a `CakeBakerScreen` value, a case in
  `ScreenHost`, and navigation calls via `ScreenManager.show`.
