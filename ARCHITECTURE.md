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
   - `ProxyProvider<CakeBakerLogicController, UpgradeShopViewmodel>`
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
- `OvenRepository` — depends on item repo's `items` and `ingredients` notifiers
  plus the upgrade repo's `upgrades` notifier. Holds `ovenState` and derived
  notifiers:
  - `canBakeCurrentCake` — combines ingredients + oven state, checks whether
    the selected cake's requirements are met and the oven is idle.
  - `currentCakeSalePrice` — combines items + oven state, computes the sale
    price for the currently selected cake.
  - `bakeTime` — derives the oven bake duration from the `faster_oven` upgrade
    level (5 seconds minus 100 ms per level, defaulting to 5 seconds when the
    upgrade is absent).
  - `autoOvenEnabled` — derived notifier tracking whether the Auto Oven
    upgrade's `enabled` flag is on.
  - `autoOvenUnlocked` — derived notifier tracking whether the `auto_oven`
    upgrade has been purchased (`level == 1`).
  Both derive from `upgrades` via `Oven.getAutoOven`, which returns the
  upgrade paired with its `AutoOvenFunctionality` (or `null` if absent).
- `OrderRepository` — holds `customerSatisfaction`, `orderCakeConfigs`,
  `orders`, `newOrderTimers` (per-tier countdown before an order appears),
  `isFirstOrder`, `randomConfig`, and the derived
  `remainingTimeUntilNextOrder` (minimum pending timer).
- `UpgradeRepository` — holds `upgrades: ValueNotifier<List<Upgrade>>`, seeded
  from `Save.upgrades`, with getters and update methods keyed by `upgradeId`.
  Also exposes a derived `upgradePages` notifier containing the unique
  `pageId`s of the current upgrades, used to build the upgrade shop's page
  selector.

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
  2. `tickAutoOven()` — when the `auto_oven` upgrade is purchased and enabled
     (`enabled` flag is on) and the oven is idle, starts baking the selected
     cake if its ingredients are available.
  3. `tickOrderCreationTimers()` — for cakes that exist in inventory and have
     no pending order timer, probabilistically selects a tier and creates a
     wait-time timer (first order has zero wait).
  4. `tickOrderCreate()` — decrements pending timers; when a timer expires,
     generates a `CakeOrder` and adds it to `orders`.
  5. `tickOrderCreationTimers()` — runs again after order creation.
  6. `tickOrderTimer()` — decrements all active orders' remaining time; expired
     orders are removed and reduce customer satisfaction.

### Player Actions on the Controller

- `bakeCake()` — validates `Oven.canBake`, subtracts ingredient requirements,
  and starts baking the selected cake.
- `buyIngredient(itemId)` — applies `Economy.buyIngredient` (affordability,
  price growth, price accountability) and updates money + ingredient.
- `setSelectedCake(tier)` — clamps selection to available cake tiers.
- `fulfillOrder(order)` — checks inventory, removes the order, deducts cakes,
  adds money, and updates customer satisfaction.
- `buyUpgrade(upgradeId)` — rejects unknown upgrades and upgrades already at
  `maxLevel`; checks that the cake at the upgrade's `cakeTier` covers its price,
  spends that cake, increments the level, applies the upgrade functionality,
  and writes the updated upgrade back to `UpgradeRepository`.
- `setAutoOvenEnabled(enabled)` — looks up the `auto_oven` upgrade via
  `Oven.getAutoOven` and writes it back with `AutoOvenFunctionality(enabled:
  enabled)`.

Viewmodels expose these as simple methods for their screens:
`KitchenViewmodel` (`bake`, `setSelectedCake`, `fulfillOrder`,
`setAutoOvenEnabled`, plus getters for items, cakes, ingredients, oven state,
oven bake time, auto oven enabled/unlocked, orders, satisfaction, sale price),
`IngredientShopViewmodel` (`buyIngredient`, items, ingredients,
money), and `UpgradeShopViewmodel` (`buyUpgrade`, `setPage`,
`calculateStatistic`, plus getters for upgrades, items, cakes, pages, and the
current page).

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

The upgrade system is integrated across domain, repository, controller, and UI:

- `Upgrade<T>` — `upgradeId`, `pageId` (upgrade shop category), `name`,
  `imageId`, `price` (paid in cakes of `cakeTier`), `cakeTier`, `level`,
  nullable `maxLevel`, and typed `functionality`. `applyFunctionality(controller)`
  executes the functionality and returns the updated upgrade.
- `UpgradeFunctionality<T>` — sealed base with part files for:
  - `EffectFunctionality` — direct gameplay effects:
    - `FasterOvenFunctionality` — no-op effect (bake time is read directly by
      `OvenRepository`).
    - `AutoOvenFunctionality` — carries an `enabled` flag toggled from the
      kitchen UI; does not change state when purchased.
    - `DenseIngredientFunctionality` — reduces an ingredient's per-cake-tier
      requirements according to `ingredientId` and
      `requirementDecrementPerCakeTier` (tier → {start level → decrement});
      `executeFunctionality` applies the decrement for the upgrade's current
      level to the ingredient and `calculateStatistic` previews it for the next
      level.
  - `PriceGrowthFunctionality` / `LinearPriceGrowthFunctionality` — price and
    tier progression formulas (`initialCakeTier`, `initialPrice`,
    `priceIncrement`, `levelsPerPriceIncrease`, `cakeTiersForLevels`).
  - `PriceGrowthAndEffectFunctionality` — composition of effect + price growth.
- `executeFunctionality` returns an updated `(functionality, Upgrade)`, with
  composition order documented as level → direct effect → price growth.
- `calculateStatistic` / `UpgradeStatistic` (`statistic/upgrade_statistic.dart`)
  describe the stat change shown in the shop. `getLabel`/`getChange` both
  receive the `AppTheme` and current `Upgrade`:
  - `NoStatistic` — blank.
  - `LockedUnlockedStatistic` — "Locked -> Unlocked" (or "Unlocked" when
    maxed), used by Auto Oven.
  - `BakeTimeStatistic` — `oldTime` → `newTime` (or just the current time when
    maxed), computed by `FasterOvenFunctionality` from the level.
  - `DecimalChangeStatistic` — decimal `oldDecimal` → `newDecimal` (blank when
    maxed), used by `DenseIngredientFunctionality` for ingredient requirements.
  `PriceGrowthAndEffectFunctionality` delegates statistics to its effect.

`Save.upgrades` currently defines:
- `faster_oven` on the `"Oven"` page: level 0, max level 45, paid in tier-1
  cakes initially, with price growth every 20 levels and tier changes at levels
  30 and 40.
- `auto_oven` on the `"Oven"` page as a one-time unlock (max level 1) that
  allows automatically baking the selected cake whenever the oven is idle, the
  ingredients are available, and the toggle is enabled.
- `dense_egg` on the `"Egg"` page: max level 23, reduces the egg requirement for
  cake tiers 1–3 at levels 0/8, 0/16, and 0/24 respectively, with price growth
  every 12 levels and a tier change at level 15.

`OvenRepository.bakeTime` listens to the upgrade list and responds to the
`faster_oven` level, while `OvenRepository.autoOvenEnabled`/`autoOvenUnlocked`
derive from the `auto_oven` upgrade's functionality flag and level.

## Persistence / Save Data

There is no real persistence yet. `lib/core/save/save.dart` holds static default
data:

- `defaultItems` — starting ingredient/cake/money definitions (initial money is
  zero).
- `upgrades` — default upgrade definitions (currently `faster_oven`,
  `auto_oven`, and `dense_egg`).
- `orderCakeConfigs` — tuning for tiers 1–3.
- `randomConfig` — global random weight settings.

Repositories initialize their notifiers from these defaults at startup.

## UI Architecture

### Screens and navigation

`ScreenManager` is a `ChangeNotifier` holding the current `CakeBakerScreen`
enum (`menuScreen`, `kitchenScreen`, `ingredientShopScreen`,
`upgradeShopScreen`), currently defaulting to `upgradeShopScreen` for
development. `ScreenHost` watches the controller's screen manager and switches
between `MenuScreen`, `KitchenScreen`, `IngredientShopScreen`, and
`UpgradeShopScreen`.

- **`KitchenScreen`** — layout with top item inventory row and four panels:
  - `OvenPanel` — bake progress (using the upgrade-derived bake time), bake
    button, navigation to ingredient shop.
  - `RecipePanel` — recipe requirements and selected-cake selector.
  - `OrdersPanel` — pending orders with countdown and fulfill actions.
  - `InfoPanel` — customer satisfaction, current sale price, an Auto Oven
    on/off `ThemableSwitchButton` (disabled until `autoOvenUnlocked`, wired to
    `setAutoOvenEnabled`), and a button navigating to the upgrade shop.
- **`IngredientShopScreen`** — buyable ingredient list showing price, owned
  amount and buy button; navigation back to the kitchen.
- **`UpgradeShopScreen`** — page selector built from
  `UpgradeRepository.upgradePages` via `SelectionView`, navigation buttons to
  the ingredient shop and kitchen, and a horizontally scrolling list of
  `UpgradeDisplay` cards for the current page. Each card shows the upgrade
  name, image, level/max, price in cakes, statistic label and change (from
  `UpgradeStatistic.getLabel`/`getChange`), and a Buy button enabled only when
  the cake balance covers the price and the upgrade is not maxed. Card width,
  image height, and button width come from `AppSizes.upgradeDisplay*`. Page
  selection is kept valid automatically if the derived pages change.
- `OrderItem` displays the single-cake `order.salePrice` (not multiplied by
  order amount a second time).
- **`MenuScreen`** — Play and (on desktop/mobile) Quit buttons.

Shared components include `SelectionView` (wrapped options with selected-option
highlighting), `FlexWrap`, and `NoIntrinsicHeight` for the shop layouts.

Screens bind to viewmodels with `context.watch` and rebuild specific panels
using `ListenableBuilder` / `ValueListenableBuilder` over merged notifiers, so
only affected widgets rebuild on state changes.

### Theme system

Theming is custom and image-based:

- `AppTheme` contains button themes, container themes, switch-button theme,
  spacing, sizes (including upgrade display dimensions), padding, typography,
  progress-bar/scrollbar themes, colors, and an `imageMap` of pre-decoded
  `ui.Image`s.
- `AppThemes.defaultTheme` defines the default styling values.
- `ThemeManager` (a `ChangeNotifier`) loads all images listed in
  `AppThemes.defaultBaseImages` asynchronously, decodes them once, and updates
  the active theme's image map.
- `AppThemeProvider` is an `InheritedNotifier<ThemeManager>` exposing the
  active `AppTheme` via `AppThemeProvider.of(context)`.
- `AppPadding` provides `large` and `medium` page padding values.
- Shared widgets (`ThemableButton`, `ThemableContainer`, `ThemableImage`,
  `ThemableProgressbar`, `ThemableScrollView`, `ThemableSwitchButton`,
  `Background`) read the theme instead of hardcoding styles.
  `ThemableSwitchButton` renders an on/off two-segment switch using
  `AppSwitchButtonTheme` with enabled/disabled, selected/unselected colors,
  and hover/pressed/focus overlays. Images are referenced by string `imageId`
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

- **No save/load or persistence** — `save.dart` only supplies defaults.
- **Fixed-tick logic** — the loop computes `dt` but passes the fixed `tickRate`
  to logic; pause/resume relies on cancelling the timer.
- **Upgrade effects are partially data-driven** — `FasterOvenFunctionality`
  acts as a no-op effect and `OvenRepository` reads the `faster_oven` upgrade
  directly by ID; its displayed statistic values are hardcoded to the current
  100 ms-per-level tuning. `DenseIngredientFunctionality` mutates ingredient
  requirements directly rather than being derived from upgrade levels, so
  re-applying or resetting levels needs care.
- **Debug start screen** — `ScreenManager` currently defaults to
  `upgradeShopScreen`; the intended entry point is `menuScreen`.
- **Order IDs** are random 5-digit values and could collide.
- **Adding a new ingredient/cake** requires updating `Save.defaultItems`, the
  image asset list in `AppThemes.names`, and possibly `orderCakeConfigs`.
- **Adding a new upgrade** requires adding its `Upgrade` entry to
  `Save.upgrades` (and its `pageId` for the shop page selector); new effect
  types extend `UpgradeFunctionality` and, if displayed, override
  `calculateStatistic`.
- **Adding a new screen** requires a `CakeBakerScreen` value, a case in
  `ScreenHost`, and navigation calls via `ScreenManager.show`.
