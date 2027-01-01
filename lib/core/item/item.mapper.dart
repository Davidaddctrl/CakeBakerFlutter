// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
// ignore_for_file: type=lint
// ignore_for_file: invalid_use_of_protected_member
// ignore_for_file: unused_element, unnecessary_cast, override_on_non_overriding_member
// ignore_for_file: strict_raw_type, inference_failure_on_untyped_parameter

part of 'item.dart';

class ItemMapper extends ClassMapperBase<Item> {
  ItemMapper._();

  static ItemMapper? _instance;
  static ItemMapper ensureInitialized() {
    if (_instance == null) {
      MapperContainer.globals.use(_instance = ItemMapper._());
      MapperContainer.globals.useAll([DecimalMapper()]);
      IngredientMapper.ensureInitialized();
      CakeMapper.ensureInitialized();
      MoneyMapper.ensureInitialized();
    }
    return _instance!;
  }

  @override
  final String id = 'Item';

  static String _$itemId(Item v) => v.itemId;
  static const Field<Item, String> _f$itemId = Field('itemId', _$itemId);
  static String _$name(Item v) => v.name;
  static const Field<Item, String> _f$name = Field('name', _$name);
  static String _$imageId(Item v) => v.imageId;
  static const Field<Item, String> _f$imageId = Field('imageId', _$imageId);
  static bool _$useSmallImage(Item v) => v.useSmallImage;
  static const Field<Item, bool> _f$useSmallImage = Field(
    'useSmallImage',
    _$useSmallImage,
  );
  static Decimal _$amount(Item v) => v.amount;
  static const Field<Item, Decimal> _f$amount = Field('amount', _$amount);

  @override
  final MappableFields<Item> fields = const {
    #itemId: _f$itemId,
    #name: _f$name,
    #imageId: _f$imageId,
    #useSmallImage: _f$useSmallImage,
    #amount: _f$amount,
  };

  static Item _instantiate(DecodingData data) {
    throw MapperException.missingSubclass(
      'Item',
      'type',
      '${data.value['type']}',
    );
  }

  @override
  final Function instantiate = _instantiate;

  static Item fromMap(Map<String, dynamic> map) {
    return ensureInitialized().decodeMap<Item>(map);
  }

  static Item fromJson(String json) {
    return ensureInitialized().decodeJson<Item>(json);
  }
}

mixin ItemMappable {
  String toJson();
  Map<String, dynamic> toMap();
  ItemCopyWith<Item, Item, Item> get copyWith;
}

abstract class ItemCopyWith<$R, $In extends Item, $Out>
    implements ClassCopyWith<$R, $In, $Out> {
  $R call({
    String? itemId,
    String? name,
    String? imageId,
    bool? useSmallImage,
    Decimal? amount,
  });
  ItemCopyWith<$R2, $In, $Out2> $chain<$R2, $Out2>(Then<$Out2, $R2> t);
}

class IngredientMapper extends SubClassMapperBase<Ingredient> {
  IngredientMapper._();

  static IngredientMapper? _instance;
  static IngredientMapper ensureInitialized() {
    if (_instance == null) {
      MapperContainer.globals.use(_instance = IngredientMapper._());
      ItemMapper.ensureInitialized().addSubMapper(_instance!);
      MapperContainer.globals.useAll([DecimalMapper()]);
    }
    return _instance!;
  }

  @override
  final String id = 'Ingredient';

  static String _$itemId(Ingredient v) => v.itemId;
  static const Field<Ingredient, String> _f$itemId = Field('itemId', _$itemId);
  static String _$name(Ingredient v) => v.name;
  static const Field<Ingredient, String> _f$name = Field('name', _$name);
  static String _$imageId(Ingredient v) => v.imageId;
  static const Field<Ingredient, String> _f$imageId = Field(
    'imageId',
    _$imageId,
  );
  static bool _$useSmallImage(Ingredient v) => v.useSmallImage;
  static const Field<Ingredient, bool> _f$useSmallImage = Field(
    'useSmallImage',
    _$useSmallImage,
  );
  static Decimal _$amount(Ingredient v) => v.amount;
  static const Field<Ingredient, Decimal> _f$amount = Field('amount', _$amount);
  static Decimal _$total(Ingredient v) => v.total;
  static const Field<Ingredient, Decimal> _f$total = Field('total', _$total);
  static Decimal _$price(Ingredient v) => v.price;
  static const Field<Ingredient, Decimal> _f$price = Field('price', _$price);
  static Decimal _$fastPriceGrowthMultiplier(Ingredient v) =>
      v.fastPriceGrowthMultiplier;
  static const Field<Ingredient, Decimal> _f$fastPriceGrowthMultiplier = Field(
    'fastPriceGrowthMultiplier',
    _$fastPriceGrowthMultiplier,
  );
  static Decimal _$increaseSlope(Ingredient v) => v.increaseSlope;
  static const Field<Ingredient, Decimal> _f$increaseSlope = Field(
    'increaseSlope',
    _$increaseSlope,
  );
  static Decimal _$increment(Ingredient v) => v.increment;
  static const Field<Ingredient, Decimal> _f$increment = Field(
    'increment',
    _$increment,
  );
  static Map<int, Decimal> _$cakeSalePriceAccountability(Ingredient v) =>
      v.cakeSalePriceAccountability;
  static const Field<Ingredient, Map<int, Decimal>>
  _f$cakeSalePriceAccountability = Field(
    'cakeSalePriceAccountability',
    _$cakeSalePriceAccountability,
    hook: IntDecimalMapHook(),
  );
  static Map<int, Decimal> _$cakeRequirements(Ingredient v) =>
      v.cakeRequirements;
  static const Field<Ingredient, Map<int, Decimal>> _f$cakeRequirements = Field(
    'cakeRequirements',
    _$cakeRequirements,
    hook: IntDecimalMapHook(),
  );

  @override
  final MappableFields<Ingredient> fields = const {
    #itemId: _f$itemId,
    #name: _f$name,
    #imageId: _f$imageId,
    #useSmallImage: _f$useSmallImage,
    #amount: _f$amount,
    #total: _f$total,
    #price: _f$price,
    #fastPriceGrowthMultiplier: _f$fastPriceGrowthMultiplier,
    #increaseSlope: _f$increaseSlope,
    #increment: _f$increment,
    #cakeSalePriceAccountability: _f$cakeSalePriceAccountability,
    #cakeRequirements: _f$cakeRequirements,
  };

  @override
  final String discriminatorKey = 'type';
  @override
  final dynamic discriminatorValue = "ingredient";
  @override
  late final ClassMapperBase superMapper = ItemMapper.ensureInitialized();

  static Ingredient _instantiate(DecodingData data) {
    return Ingredient(
      itemId: data.dec(_f$itemId),
      name: data.dec(_f$name),
      imageId: data.dec(_f$imageId),
      useSmallImage: data.dec(_f$useSmallImage),
      amount: data.dec(_f$amount),
      total: data.dec(_f$total),
      price: data.dec(_f$price),
      fastPriceGrowthMultiplier: data.dec(_f$fastPriceGrowthMultiplier),
      increaseSlope: data.dec(_f$increaseSlope),
      increment: data.dec(_f$increment),
      cakeSalePriceAccountability: data.dec(_f$cakeSalePriceAccountability),
      cakeRequirements: data.dec(_f$cakeRequirements),
    );
  }

  @override
  final Function instantiate = _instantiate;

  static Ingredient fromMap(Map<String, dynamic> map) {
    return ensureInitialized().decodeMap<Ingredient>(map);
  }

  static Ingredient fromJson(String json) {
    return ensureInitialized().decodeJson<Ingredient>(json);
  }
}

mixin IngredientMappable {
  String toJson() {
    return IngredientMapper.ensureInitialized().encodeJson<Ingredient>(
      this as Ingredient,
    );
  }

  Map<String, dynamic> toMap() {
    return IngredientMapper.ensureInitialized().encodeMap<Ingredient>(
      this as Ingredient,
    );
  }

  IngredientCopyWith<Ingredient, Ingredient, Ingredient> get copyWith =>
      _IngredientCopyWithImpl<Ingredient, Ingredient>(
        this as Ingredient,
        $identity,
        $identity,
      );
  @override
  String toString() {
    return IngredientMapper.ensureInitialized().stringifyValue(
      this as Ingredient,
    );
  }

  @override
  bool operator ==(Object other) {
    return IngredientMapper.ensureInitialized().equalsValue(
      this as Ingredient,
      other,
    );
  }

  @override
  int get hashCode {
    return IngredientMapper.ensureInitialized().hashValue(this as Ingredient);
  }
}

extension IngredientValueCopy<$R, $Out>
    on ObjectCopyWith<$R, Ingredient, $Out> {
  IngredientCopyWith<$R, Ingredient, $Out> get $asIngredient =>
      $base.as((v, t, t2) => _IngredientCopyWithImpl<$R, $Out>(v, t, t2));
}

abstract class IngredientCopyWith<$R, $In extends Ingredient, $Out>
    implements ItemCopyWith<$R, $In, $Out> {
  MapCopyWith<$R, int, Decimal, ObjectCopyWith<$R, Decimal, Decimal>>
  get cakeSalePriceAccountability;
  MapCopyWith<$R, int, Decimal, ObjectCopyWith<$R, Decimal, Decimal>>
  get cakeRequirements;
  @override
  $R call({
    String? itemId,
    String? name,
    String? imageId,
    bool? useSmallImage,
    Decimal? amount,
    Decimal? total,
    Decimal? price,
    Decimal? fastPriceGrowthMultiplier,
    Decimal? increaseSlope,
    Decimal? increment,
    Map<int, Decimal>? cakeSalePriceAccountability,
    Map<int, Decimal>? cakeRequirements,
  });
  IngredientCopyWith<$R2, $In, $Out2> $chain<$R2, $Out2>(Then<$Out2, $R2> t);
}

class _IngredientCopyWithImpl<$R, $Out>
    extends ClassCopyWithBase<$R, Ingredient, $Out>
    implements IngredientCopyWith<$R, Ingredient, $Out> {
  _IngredientCopyWithImpl(super.value, super.then, super.then2);

  @override
  late final ClassMapperBase<Ingredient> $mapper =
      IngredientMapper.ensureInitialized();
  @override
  MapCopyWith<$R, int, Decimal, ObjectCopyWith<$R, Decimal, Decimal>>
  get cakeSalePriceAccountability => MapCopyWith(
    $value.cakeSalePriceAccountability,
    (v, t) => ObjectCopyWith(v, $identity, t),
    (v) => call(cakeSalePriceAccountability: v),
  );
  @override
  MapCopyWith<$R, int, Decimal, ObjectCopyWith<$R, Decimal, Decimal>>
  get cakeRequirements => MapCopyWith(
    $value.cakeRequirements,
    (v, t) => ObjectCopyWith(v, $identity, t),
    (v) => call(cakeRequirements: v),
  );
  @override
  $R call({
    String? itemId,
    String? name,
    String? imageId,
    bool? useSmallImage,
    Decimal? amount,
    Decimal? total,
    Decimal? price,
    Decimal? fastPriceGrowthMultiplier,
    Decimal? increaseSlope,
    Decimal? increment,
    Map<int, Decimal>? cakeSalePriceAccountability,
    Map<int, Decimal>? cakeRequirements,
  }) => $apply(
    FieldCopyWithData({
      if (itemId != null) #itemId: itemId,
      if (name != null) #name: name,
      if (imageId != null) #imageId: imageId,
      if (useSmallImage != null) #useSmallImage: useSmallImage,
      if (amount != null) #amount: amount,
      if (total != null) #total: total,
      if (price != null) #price: price,
      if (fastPriceGrowthMultiplier != null)
        #fastPriceGrowthMultiplier: fastPriceGrowthMultiplier,
      if (increaseSlope != null) #increaseSlope: increaseSlope,
      if (increment != null) #increment: increment,
      if (cakeSalePriceAccountability != null)
        #cakeSalePriceAccountability: cakeSalePriceAccountability,
      if (cakeRequirements != null) #cakeRequirements: cakeRequirements,
    }),
  );
  @override
  Ingredient $make(CopyWithData data) => Ingredient(
    itemId: data.get(#itemId, or: $value.itemId),
    name: data.get(#name, or: $value.name),
    imageId: data.get(#imageId, or: $value.imageId),
    useSmallImage: data.get(#useSmallImage, or: $value.useSmallImage),
    amount: data.get(#amount, or: $value.amount),
    total: data.get(#total, or: $value.total),
    price: data.get(#price, or: $value.price),
    fastPriceGrowthMultiplier: data.get(
      #fastPriceGrowthMultiplier,
      or: $value.fastPriceGrowthMultiplier,
    ),
    increaseSlope: data.get(#increaseSlope, or: $value.increaseSlope),
    increment: data.get(#increment, or: $value.increment),
    cakeSalePriceAccountability: data.get(
      #cakeSalePriceAccountability,
      or: $value.cakeSalePriceAccountability,
    ),
    cakeRequirements: data.get(#cakeRequirements, or: $value.cakeRequirements),
  );

  @override
  IngredientCopyWith<$R2, Ingredient, $Out2> $chain<$R2, $Out2>(
    Then<$Out2, $R2> t,
  ) => _IngredientCopyWithImpl<$R2, $Out2>($value, $cast, t);
}

class CakeMapper extends SubClassMapperBase<Cake> {
  CakeMapper._();

  static CakeMapper? _instance;
  static CakeMapper ensureInitialized() {
    if (_instance == null) {
      MapperContainer.globals.use(_instance = CakeMapper._());
      ItemMapper.ensureInitialized().addSubMapper(_instance!);
      MapperContainer.globals.useAll([DecimalMapper()]);
    }
    return _instance!;
  }

  @override
  final String id = 'Cake';

  static String _$itemId(Cake v) => v.itemId;
  static const Field<Cake, String> _f$itemId = Field('itemId', _$itemId);
  static String _$name(Cake v) => v.name;
  static const Field<Cake, String> _f$name = Field('name', _$name);
  static String _$imageId(Cake v) => v.imageId;
  static const Field<Cake, String> _f$imageId = Field('imageId', _$imageId);
  static bool _$useSmallImage(Cake v) => v.useSmallImage;
  static const Field<Cake, bool> _f$useSmallImage = Field(
    'useSmallImage',
    _$useSmallImage,
  );
  static Decimal _$amount(Cake v) => v.amount;
  static const Field<Cake, Decimal> _f$amount = Field('amount', _$amount);
  static int _$tier(Cake v) => v.tier;
  static const Field<Cake, int> _f$tier = Field('tier', _$tier);
  static Decimal _$baseSalePrice(Cake v) => v.baseSalePrice;
  static const Field<Cake, Decimal> _f$baseSalePrice = Field(
    'baseSalePrice',
    _$baseSalePrice,
  );

  @override
  final MappableFields<Cake> fields = const {
    #itemId: _f$itemId,
    #name: _f$name,
    #imageId: _f$imageId,
    #useSmallImage: _f$useSmallImage,
    #amount: _f$amount,
    #tier: _f$tier,
    #baseSalePrice: _f$baseSalePrice,
  };

  @override
  final String discriminatorKey = 'type';
  @override
  final dynamic discriminatorValue = "cake";
  @override
  late final ClassMapperBase superMapper = ItemMapper.ensureInitialized();

  static Cake _instantiate(DecodingData data) {
    return Cake(
      itemId: data.dec(_f$itemId),
      name: data.dec(_f$name),
      imageId: data.dec(_f$imageId),
      useSmallImage: data.dec(_f$useSmallImage),
      amount: data.dec(_f$amount),
      tier: data.dec(_f$tier),
      baseSalePrice: data.dec(_f$baseSalePrice),
    );
  }

  @override
  final Function instantiate = _instantiate;

  static Cake fromMap(Map<String, dynamic> map) {
    return ensureInitialized().decodeMap<Cake>(map);
  }

  static Cake fromJson(String json) {
    return ensureInitialized().decodeJson<Cake>(json);
  }
}

mixin CakeMappable {
  String toJson() {
    return CakeMapper.ensureInitialized().encodeJson<Cake>(this as Cake);
  }

  Map<String, dynamic> toMap() {
    return CakeMapper.ensureInitialized().encodeMap<Cake>(this as Cake);
  }

  CakeCopyWith<Cake, Cake, Cake> get copyWith =>
      _CakeCopyWithImpl<Cake, Cake>(this as Cake, $identity, $identity);
  @override
  String toString() {
    return CakeMapper.ensureInitialized().stringifyValue(this as Cake);
  }

  @override
  bool operator ==(Object other) {
    return CakeMapper.ensureInitialized().equalsValue(this as Cake, other);
  }

  @override
  int get hashCode {
    return CakeMapper.ensureInitialized().hashValue(this as Cake);
  }
}

extension CakeValueCopy<$R, $Out> on ObjectCopyWith<$R, Cake, $Out> {
  CakeCopyWith<$R, Cake, $Out> get $asCake =>
      $base.as((v, t, t2) => _CakeCopyWithImpl<$R, $Out>(v, t, t2));
}

abstract class CakeCopyWith<$R, $In extends Cake, $Out>
    implements ItemCopyWith<$R, $In, $Out> {
  @override
  $R call({
    String? itemId,
    String? name,
    String? imageId,
    bool? useSmallImage,
    Decimal? amount,
    int? tier,
    Decimal? baseSalePrice,
  });
  CakeCopyWith<$R2, $In, $Out2> $chain<$R2, $Out2>(Then<$Out2, $R2> t);
}

class _CakeCopyWithImpl<$R, $Out> extends ClassCopyWithBase<$R, Cake, $Out>
    implements CakeCopyWith<$R, Cake, $Out> {
  _CakeCopyWithImpl(super.value, super.then, super.then2);

  @override
  late final ClassMapperBase<Cake> $mapper = CakeMapper.ensureInitialized();
  @override
  $R call({
    String? itemId,
    String? name,
    String? imageId,
    bool? useSmallImage,
    Decimal? amount,
    int? tier,
    Decimal? baseSalePrice,
  }) => $apply(
    FieldCopyWithData({
      if (itemId != null) #itemId: itemId,
      if (name != null) #name: name,
      if (imageId != null) #imageId: imageId,
      if (useSmallImage != null) #useSmallImage: useSmallImage,
      if (amount != null) #amount: amount,
      if (tier != null) #tier: tier,
      if (baseSalePrice != null) #baseSalePrice: baseSalePrice,
    }),
  );
  @override
  Cake $make(CopyWithData data) => Cake(
    itemId: data.get(#itemId, or: $value.itemId),
    name: data.get(#name, or: $value.name),
    imageId: data.get(#imageId, or: $value.imageId),
    useSmallImage: data.get(#useSmallImage, or: $value.useSmallImage),
    amount: data.get(#amount, or: $value.amount),
    tier: data.get(#tier, or: $value.tier),
    baseSalePrice: data.get(#baseSalePrice, or: $value.baseSalePrice),
  );

  @override
  CakeCopyWith<$R2, Cake, $Out2> $chain<$R2, $Out2>(Then<$Out2, $R2> t) =>
      _CakeCopyWithImpl<$R2, $Out2>($value, $cast, t);
}

class MoneyMapper extends SubClassMapperBase<Money> {
  MoneyMapper._();

  static MoneyMapper? _instance;
  static MoneyMapper ensureInitialized() {
    if (_instance == null) {
      MapperContainer.globals.use(_instance = MoneyMapper._());
      ItemMapper.ensureInitialized().addSubMapper(_instance!);
      MapperContainer.globals.useAll([DecimalMapper()]);
    }
    return _instance!;
  }

  @override
  final String id = 'Money';

  static String _$itemId(Money v) => v.itemId;
  static const Field<Money, String> _f$itemId = Field('itemId', _$itemId);
  static String _$name(Money v) => v.name;
  static const Field<Money, String> _f$name = Field('name', _$name);
  static String _$imageId(Money v) => v.imageId;
  static const Field<Money, String> _f$imageId = Field('imageId', _$imageId);
  static bool _$useSmallImage(Money v) => v.useSmallImage;
  static const Field<Money, bool> _f$useSmallImage = Field(
    'useSmallImage',
    _$useSmallImage,
  );
  static Decimal _$amount(Money v) => v.amount;
  static const Field<Money, Decimal> _f$amount = Field('amount', _$amount);

  @override
  final MappableFields<Money> fields = const {
    #itemId: _f$itemId,
    #name: _f$name,
    #imageId: _f$imageId,
    #useSmallImage: _f$useSmallImage,
    #amount: _f$amount,
  };

  @override
  final String discriminatorKey = 'type';
  @override
  final dynamic discriminatorValue = "money";
  @override
  late final ClassMapperBase superMapper = ItemMapper.ensureInitialized();

  static Money _instantiate(DecodingData data) {
    return Money(
      itemId: data.dec(_f$itemId),
      name: data.dec(_f$name),
      imageId: data.dec(_f$imageId),
      useSmallImage: data.dec(_f$useSmallImage),
      amount: data.dec(_f$amount),
    );
  }

  @override
  final Function instantiate = _instantiate;

  static Money fromMap(Map<String, dynamic> map) {
    return ensureInitialized().decodeMap<Money>(map);
  }

  static Money fromJson(String json) {
    return ensureInitialized().decodeJson<Money>(json);
  }
}

mixin MoneyMappable {
  String toJson() {
    return MoneyMapper.ensureInitialized().encodeJson<Money>(this as Money);
  }

  Map<String, dynamic> toMap() {
    return MoneyMapper.ensureInitialized().encodeMap<Money>(this as Money);
  }

  MoneyCopyWith<Money, Money, Money> get copyWith =>
      _MoneyCopyWithImpl<Money, Money>(this as Money, $identity, $identity);
  @override
  String toString() {
    return MoneyMapper.ensureInitialized().stringifyValue(this as Money);
  }

  @override
  bool operator ==(Object other) {
    return MoneyMapper.ensureInitialized().equalsValue(this as Money, other);
  }

  @override
  int get hashCode {
    return MoneyMapper.ensureInitialized().hashValue(this as Money);
  }
}

extension MoneyValueCopy<$R, $Out> on ObjectCopyWith<$R, Money, $Out> {
  MoneyCopyWith<$R, Money, $Out> get $asMoney =>
      $base.as((v, t, t2) => _MoneyCopyWithImpl<$R, $Out>(v, t, t2));
}

abstract class MoneyCopyWith<$R, $In extends Money, $Out>
    implements ItemCopyWith<$R, $In, $Out> {
  @override
  $R call({
    String? itemId,
    String? name,
    String? imageId,
    bool? useSmallImage,
    Decimal? amount,
  });
  MoneyCopyWith<$R2, $In, $Out2> $chain<$R2, $Out2>(Then<$Out2, $R2> t);
}

class _MoneyCopyWithImpl<$R, $Out> extends ClassCopyWithBase<$R, Money, $Out>
    implements MoneyCopyWith<$R, Money, $Out> {
  _MoneyCopyWithImpl(super.value, super.then, super.then2);

  @override
  late final ClassMapperBase<Money> $mapper = MoneyMapper.ensureInitialized();
  @override
  $R call({
    String? itemId,
    String? name,
    String? imageId,
    bool? useSmallImage,
    Decimal? amount,
  }) => $apply(
    FieldCopyWithData({
      if (itemId != null) #itemId: itemId,
      if (name != null) #name: name,
      if (imageId != null) #imageId: imageId,
      if (useSmallImage != null) #useSmallImage: useSmallImage,
      if (amount != null) #amount: amount,
    }),
  );
  @override
  Money $make(CopyWithData data) => Money(
    itemId: data.get(#itemId, or: $value.itemId),
    name: data.get(#name, or: $value.name),
    imageId: data.get(#imageId, or: $value.imageId),
    useSmallImage: data.get(#useSmallImage, or: $value.useSmallImage),
    amount: data.get(#amount, or: $value.amount),
  );

  @override
  MoneyCopyWith<$R2, Money, $Out2> $chain<$R2, $Out2>(Then<$Out2, $R2> t) =>
      _MoneyCopyWithImpl<$R2, $Out2>($value, $cast, t);
}

