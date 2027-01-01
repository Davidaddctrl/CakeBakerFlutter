// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
// ignore_for_file: type=lint
// ignore_for_file: invalid_use_of_protected_member
// ignore_for_file: unused_element, unnecessary_cast, override_on_non_overriding_member
// ignore_for_file: strict_raw_type, inference_failure_on_untyped_parameter

part of 'upgrade_functionality.dart';

class UpgradeFunctionalityMapper extends ClassMapperBase<UpgradeFunctionality> {
  UpgradeFunctionalityMapper._();

  static UpgradeFunctionalityMapper? _instance;
  static UpgradeFunctionalityMapper ensureInitialized() {
    if (_instance == null) {
      MapperContainer.globals.use(_instance = UpgradeFunctionalityMapper._());
      MapperContainer.globals.useAll([DecimalMapper()]);
      PriceGrowthAndEffectFunctionalityMapper.ensureInitialized();
      LinearPriceGrowthFunctionalityMapper.ensureInitialized();
      FasterOvenFunctionalityMapper.ensureInitialized();
      AutoOvenFunctionalityMapper.ensureInitialized();
      DenseIngredientFunctionalityMapper.ensureInitialized();
      CheaperIngredientFunctionalityMapper.ensureInitialized();
    }
    return _instance!;
  }

  @override
  final String id = 'UpgradeFunctionality';

  @override
  final MappableFields<UpgradeFunctionality> fields = const {};

  static UpgradeFunctionality _instantiate(DecodingData data) {
    throw MapperException.missingSubclass(
      'UpgradeFunctionality',
      'type',
      '${data.value['type']}',
    );
  }

  @override
  final Function instantiate = _instantiate;

  static UpgradeFunctionality fromMap(Map<String, dynamic> map) {
    return ensureInitialized().decodeMap<UpgradeFunctionality>(map);
  }

  static UpgradeFunctionality fromJson(String json) {
    return ensureInitialized().decodeJson<UpgradeFunctionality>(json);
  }
}

mixin UpgradeFunctionalityMappable {
  String toJson();
  Map<String, dynamic> toMap();
  UpgradeFunctionalityCopyWith<
    UpgradeFunctionality,
    UpgradeFunctionality,
    UpgradeFunctionality
  >
  get copyWith;
}

abstract class UpgradeFunctionalityCopyWith<
  $R,
  $In extends UpgradeFunctionality,
  $Out
>
    implements ClassCopyWith<$R, $In, $Out> {
  $R call();
  UpgradeFunctionalityCopyWith<$R2, $In, $Out2> $chain<$R2, $Out2>(
    Then<$Out2, $R2> t,
  );
}

class PriceGrowthAndEffectFunctionalityMapper
    extends SubClassMapperBase<PriceGrowthAndEffectFunctionality> {
  PriceGrowthAndEffectFunctionalityMapper._();

  static PriceGrowthAndEffectFunctionalityMapper? _instance;
  static PriceGrowthAndEffectFunctionalityMapper ensureInitialized() {
    if (_instance == null) {
      MapperContainer.globals.use(
        _instance = PriceGrowthAndEffectFunctionalityMapper._(),
      );
      UpgradeFunctionalityMapper.ensureInitialized().addSubMapper(_instance!);
      MapperContainer.globals.useAll([DecimalMapper()]);
      UpgradeFunctionalityMapper.ensureInitialized();
    }
    return _instance!;
  }

  @override
  final String id = 'PriceGrowthAndEffectFunctionality';
  @override
  Function get typeFactory =>
      <E extends UpgradeFunctionality, P extends UpgradeFunctionality>(f) =>
          f<PriceGrowthAndEffectFunctionality<E, P>>();

  static UpgradeFunctionality _$effect(PriceGrowthAndEffectFunctionality v) =>
      v.effect;
  static dynamic _arg$effect<
    E extends UpgradeFunctionality,
    P extends UpgradeFunctionality
  >(f) => f<E>();
  static const Field<PriceGrowthAndEffectFunctionality, UpgradeFunctionality>
  _f$effect = Field('effect', _$effect, arg: _arg$effect);
  static UpgradeFunctionality _$priceGrowth(
    PriceGrowthAndEffectFunctionality v,
  ) => v.priceGrowth;
  static dynamic _arg$priceGrowth<
    E extends UpgradeFunctionality,
    P extends UpgradeFunctionality
  >(f) => f<P>();
  static const Field<PriceGrowthAndEffectFunctionality, UpgradeFunctionality>
  _f$priceGrowth = Field('priceGrowth', _$priceGrowth, arg: _arg$priceGrowth);

  @override
  final MappableFields<PriceGrowthAndEffectFunctionality> fields = const {
    #effect: _f$effect,
    #priceGrowth: _f$priceGrowth,
  };

  @override
  final String discriminatorKey = 'type';
  @override
  final dynamic discriminatorValue = 'PriceGrowthAndEffectFunctionality';
  @override
  late final ClassMapperBase superMapper =
      UpgradeFunctionalityMapper.ensureInitialized();

  @override
  DecodingContext inherit(DecodingContext context) {
    return context.inherit(
      args: () => [UpgradeFunctionality, UpgradeFunctionality],
    );
  }

  static PriceGrowthAndEffectFunctionality<E, P> _instantiate<
    E extends UpgradeFunctionality,
    P extends UpgradeFunctionality
  >(DecodingData data) {
    return PriceGrowthAndEffectFunctionality(
      effect: data.dec(_f$effect),
      priceGrowth: data.dec(_f$priceGrowth),
    );
  }

  @override
  final Function instantiate = _instantiate;

  static PriceGrowthAndEffectFunctionality<E, P> fromMap<
    E extends UpgradeFunctionality,
    P extends UpgradeFunctionality
  >(Map<String, dynamic> map) {
    return ensureInitialized()
        .decodeMap<PriceGrowthAndEffectFunctionality<E, P>>(map);
  }

  static PriceGrowthAndEffectFunctionality<E, P> fromJson<
    E extends UpgradeFunctionality,
    P extends UpgradeFunctionality
  >(String json) {
    return ensureInitialized()
        .decodeJson<PriceGrowthAndEffectFunctionality<E, P>>(json);
  }
}

mixin PriceGrowthAndEffectFunctionalityMappable<
  E extends UpgradeFunctionality,
  P extends UpgradeFunctionality
> {
  String toJson() {
    return PriceGrowthAndEffectFunctionalityMapper.ensureInitialized()
        .encodeJson<PriceGrowthAndEffectFunctionality<E, P>>(
          this as PriceGrowthAndEffectFunctionality<E, P>,
        );
  }

  Map<String, dynamic> toMap() {
    return PriceGrowthAndEffectFunctionalityMapper.ensureInitialized()
        .encodeMap<PriceGrowthAndEffectFunctionality<E, P>>(
          this as PriceGrowthAndEffectFunctionality<E, P>,
        );
  }

  PriceGrowthAndEffectFunctionalityCopyWith<
    PriceGrowthAndEffectFunctionality<E, P>,
    PriceGrowthAndEffectFunctionality<E, P>,
    PriceGrowthAndEffectFunctionality<E, P>,
    E,
    P
  >
  get copyWith =>
      _PriceGrowthAndEffectFunctionalityCopyWithImpl<
        PriceGrowthAndEffectFunctionality<E, P>,
        PriceGrowthAndEffectFunctionality<E, P>,
        E,
        P
      >(this as PriceGrowthAndEffectFunctionality<E, P>, $identity, $identity);
  @override
  String toString() {
    return PriceGrowthAndEffectFunctionalityMapper.ensureInitialized()
        .stringifyValue(this as PriceGrowthAndEffectFunctionality<E, P>);
  }

  @override
  bool operator ==(Object other) {
    return PriceGrowthAndEffectFunctionalityMapper.ensureInitialized()
        .equalsValue(this as PriceGrowthAndEffectFunctionality<E, P>, other);
  }

  @override
  int get hashCode {
    return PriceGrowthAndEffectFunctionalityMapper.ensureInitialized()
        .hashValue(this as PriceGrowthAndEffectFunctionality<E, P>);
  }
}

extension PriceGrowthAndEffectFunctionalityValueCopy<
  $R,
  $Out,
  E extends UpgradeFunctionality,
  P extends UpgradeFunctionality
>
    on ObjectCopyWith<$R, PriceGrowthAndEffectFunctionality<E, P>, $Out> {
  PriceGrowthAndEffectFunctionalityCopyWith<
    $R,
    PriceGrowthAndEffectFunctionality<E, P>,
    $Out,
    E,
    P
  >
  get $asPriceGrowthAndEffectFunctionality => $base.as(
    (v, t, t2) =>
        _PriceGrowthAndEffectFunctionalityCopyWithImpl<$R, $Out, E, P>(
          v,
          t,
          t2,
        ),
  );
}

abstract class PriceGrowthAndEffectFunctionalityCopyWith<
  $R,
  $In extends PriceGrowthAndEffectFunctionality<E, P>,
  $Out,
  E extends UpgradeFunctionality,
  P extends UpgradeFunctionality
>
    implements UpgradeFunctionalityCopyWith<$R, $In, $Out> {
  UpgradeFunctionalityCopyWith<$R, UpgradeFunctionality, E> get effect;
  UpgradeFunctionalityCopyWith<$R, UpgradeFunctionality, P> get priceGrowth;
  @override
  $R call({E? effect, P? priceGrowth});
  PriceGrowthAndEffectFunctionalityCopyWith<$R2, $In, $Out2, E, P>
  $chain<$R2, $Out2>(Then<$Out2, $R2> t);
}

class _PriceGrowthAndEffectFunctionalityCopyWithImpl<
  $R,
  $Out,
  E extends UpgradeFunctionality,
  P extends UpgradeFunctionality
>
    extends ClassCopyWithBase<$R, PriceGrowthAndEffectFunctionality<E, P>, $Out>
    implements
        PriceGrowthAndEffectFunctionalityCopyWith<
          $R,
          PriceGrowthAndEffectFunctionality<E, P>,
          $Out,
          E,
          P
        > {
  _PriceGrowthAndEffectFunctionalityCopyWithImpl(
    super.value,
    super.then,
    super.then2,
  );

  @override
  late final ClassMapperBase<PriceGrowthAndEffectFunctionality> $mapper =
      PriceGrowthAndEffectFunctionalityMapper.ensureInitialized();
  @override
  UpgradeFunctionalityCopyWith<$R, UpgradeFunctionality, E> get effect =>
      $value.effect.copyWith.$chain((v) => call(effect: v));
  @override
  UpgradeFunctionalityCopyWith<$R, UpgradeFunctionality, P> get priceGrowth =>
      $value.priceGrowth.copyWith.$chain((v) => call(priceGrowth: v));
  @override
  $R call({E? effect, P? priceGrowth}) => $apply(
    FieldCopyWithData({
      if (effect != null) #effect: effect,
      if (priceGrowth != null) #priceGrowth: priceGrowth,
    }),
  );
  @override
  PriceGrowthAndEffectFunctionality<E, P> $make(CopyWithData data) =>
      PriceGrowthAndEffectFunctionality(
        effect: data.get(#effect, or: $value.effect),
        priceGrowth: data.get(#priceGrowth, or: $value.priceGrowth),
      );

  @override
  PriceGrowthAndEffectFunctionalityCopyWith<
    $R2,
    PriceGrowthAndEffectFunctionality<E, P>,
    $Out2,
    E,
    P
  >
  $chain<$R2, $Out2>(Then<$Out2, $R2> t) =>
      _PriceGrowthAndEffectFunctionalityCopyWithImpl<$R2, $Out2, E, P>(
        $value,
        $cast,
        t,
      );
}

class LinearPriceGrowthFunctionalityMapper
    extends SubClassMapperBase<LinearPriceGrowthFunctionality> {
  LinearPriceGrowthFunctionalityMapper._();

  static LinearPriceGrowthFunctionalityMapper? _instance;
  static LinearPriceGrowthFunctionalityMapper ensureInitialized() {
    if (_instance == null) {
      MapperContainer.globals.use(
        _instance = LinearPriceGrowthFunctionalityMapper._(),
      );
      UpgradeFunctionalityMapper.ensureInitialized().addSubMapper(_instance!);
      MapperContainer.globals.useAll([DecimalMapper()]);
    }
    return _instance!;
  }

  @override
  final String id = 'LinearPriceGrowthFunctionality';

  static int _$initialCakeTier(LinearPriceGrowthFunctionality v) =>
      v.initialCakeTier;
  static const Field<LinearPriceGrowthFunctionality, int> _f$initialCakeTier =
      Field('initialCakeTier', _$initialCakeTier);
  static Decimal _$initialPrice(LinearPriceGrowthFunctionality v) =>
      v.initialPrice;
  static const Field<LinearPriceGrowthFunctionality, Decimal> _f$initialPrice =
      Field('initialPrice', _$initialPrice);
  static Decimal _$priceIncrement(LinearPriceGrowthFunctionality v) =>
      v.priceIncrement;
  static const Field<LinearPriceGrowthFunctionality, Decimal>
  _f$priceIncrement = Field('priceIncrement', _$priceIncrement);
  static int _$levelsPerPriceIncrease(LinearPriceGrowthFunctionality v) =>
      v.levelsPerPriceIncrease;
  static const Field<LinearPriceGrowthFunctionality, int>
  _f$levelsPerPriceIncrease = Field(
    'levelsPerPriceIncrease',
    _$levelsPerPriceIncrease,
  );
  static Map<int, int> _$cakeTiersForLevels(LinearPriceGrowthFunctionality v) =>
      v.cakeTiersForLevels;
  static const Field<LinearPriceGrowthFunctionality, Map<int, int>>
  _f$cakeTiersForLevels = Field(
    'cakeTiersForLevels',
    _$cakeTiersForLevels,
    hook: IntIntMapHook(),
  );

  @override
  final MappableFields<LinearPriceGrowthFunctionality> fields = const {
    #initialCakeTier: _f$initialCakeTier,
    #initialPrice: _f$initialPrice,
    #priceIncrement: _f$priceIncrement,
    #levelsPerPriceIncrease: _f$levelsPerPriceIncrease,
    #cakeTiersForLevels: _f$cakeTiersForLevels,
  };

  @override
  final String discriminatorKey = 'type';
  @override
  final dynamic discriminatorValue = 'LinearPriceGrowthFunctionality';
  @override
  late final ClassMapperBase superMapper =
      UpgradeFunctionalityMapper.ensureInitialized();

  static LinearPriceGrowthFunctionality _instantiate(DecodingData data) {
    return LinearPriceGrowthFunctionality(
      initialCakeTier: data.dec(_f$initialCakeTier),
      initialPrice: data.dec(_f$initialPrice),
      priceIncrement: data.dec(_f$priceIncrement),
      levelsPerPriceIncrease: data.dec(_f$levelsPerPriceIncrease),
      cakeTiersForLevels: data.dec(_f$cakeTiersForLevels),
    );
  }

  @override
  final Function instantiate = _instantiate;

  static LinearPriceGrowthFunctionality fromMap(Map<String, dynamic> map) {
    return ensureInitialized().decodeMap<LinearPriceGrowthFunctionality>(map);
  }

  static LinearPriceGrowthFunctionality fromJson(String json) {
    return ensureInitialized().decodeJson<LinearPriceGrowthFunctionality>(json);
  }
}

mixin LinearPriceGrowthFunctionalityMappable {
  String toJson() {
    return LinearPriceGrowthFunctionalityMapper.ensureInitialized()
        .encodeJson<LinearPriceGrowthFunctionality>(
          this as LinearPriceGrowthFunctionality,
        );
  }

  Map<String, dynamic> toMap() {
    return LinearPriceGrowthFunctionalityMapper.ensureInitialized()
        .encodeMap<LinearPriceGrowthFunctionality>(
          this as LinearPriceGrowthFunctionality,
        );
  }

  LinearPriceGrowthFunctionalityCopyWith<
    LinearPriceGrowthFunctionality,
    LinearPriceGrowthFunctionality,
    LinearPriceGrowthFunctionality
  >
  get copyWith =>
      _LinearPriceGrowthFunctionalityCopyWithImpl<
        LinearPriceGrowthFunctionality,
        LinearPriceGrowthFunctionality
      >(this as LinearPriceGrowthFunctionality, $identity, $identity);
  @override
  String toString() {
    return LinearPriceGrowthFunctionalityMapper.ensureInitialized()
        .stringifyValue(this as LinearPriceGrowthFunctionality);
  }

  @override
  bool operator ==(Object other) {
    return LinearPriceGrowthFunctionalityMapper.ensureInitialized().equalsValue(
      this as LinearPriceGrowthFunctionality,
      other,
    );
  }

  @override
  int get hashCode {
    return LinearPriceGrowthFunctionalityMapper.ensureInitialized().hashValue(
      this as LinearPriceGrowthFunctionality,
    );
  }
}

extension LinearPriceGrowthFunctionalityValueCopy<$R, $Out>
    on ObjectCopyWith<$R, LinearPriceGrowthFunctionality, $Out> {
  LinearPriceGrowthFunctionalityCopyWith<
    $R,
    LinearPriceGrowthFunctionality,
    $Out
  >
  get $asLinearPriceGrowthFunctionality => $base.as(
    (v, t, t2) =>
        _LinearPriceGrowthFunctionalityCopyWithImpl<$R, $Out>(v, t, t2),
  );
}

abstract class LinearPriceGrowthFunctionalityCopyWith<
  $R,
  $In extends LinearPriceGrowthFunctionality,
  $Out
>
    implements UpgradeFunctionalityCopyWith<$R, $In, $Out> {
  MapCopyWith<$R, int, int, ObjectCopyWith<$R, int, int>>
  get cakeTiersForLevels;
  @override
  $R call({
    int? initialCakeTier,
    Decimal? initialPrice,
    Decimal? priceIncrement,
    int? levelsPerPriceIncrease,
    Map<int, int>? cakeTiersForLevels,
  });
  LinearPriceGrowthFunctionalityCopyWith<$R2, $In, $Out2> $chain<$R2, $Out2>(
    Then<$Out2, $R2> t,
  );
}

class _LinearPriceGrowthFunctionalityCopyWithImpl<$R, $Out>
    extends ClassCopyWithBase<$R, LinearPriceGrowthFunctionality, $Out>
    implements
        LinearPriceGrowthFunctionalityCopyWith<
          $R,
          LinearPriceGrowthFunctionality,
          $Out
        > {
  _LinearPriceGrowthFunctionalityCopyWithImpl(
    super.value,
    super.then,
    super.then2,
  );

  @override
  late final ClassMapperBase<LinearPriceGrowthFunctionality> $mapper =
      LinearPriceGrowthFunctionalityMapper.ensureInitialized();
  @override
  MapCopyWith<$R, int, int, ObjectCopyWith<$R, int, int>>
  get cakeTiersForLevels => MapCopyWith(
    $value.cakeTiersForLevels,
    (v, t) => ObjectCopyWith(v, $identity, t),
    (v) => call(cakeTiersForLevels: v),
  );
  @override
  $R call({
    int? initialCakeTier,
    Decimal? initialPrice,
    Decimal? priceIncrement,
    int? levelsPerPriceIncrease,
    Map<int, int>? cakeTiersForLevels,
  }) => $apply(
    FieldCopyWithData({
      if (initialCakeTier != null) #initialCakeTier: initialCakeTier,
      if (initialPrice != null) #initialPrice: initialPrice,
      if (priceIncrement != null) #priceIncrement: priceIncrement,
      if (levelsPerPriceIncrease != null)
        #levelsPerPriceIncrease: levelsPerPriceIncrease,
      if (cakeTiersForLevels != null) #cakeTiersForLevels: cakeTiersForLevels,
    }),
  );
  @override
  LinearPriceGrowthFunctionality $make(CopyWithData data) =>
      LinearPriceGrowthFunctionality(
        initialCakeTier: data.get(#initialCakeTier, or: $value.initialCakeTier),
        initialPrice: data.get(#initialPrice, or: $value.initialPrice),
        priceIncrement: data.get(#priceIncrement, or: $value.priceIncrement),
        levelsPerPriceIncrease: data.get(
          #levelsPerPriceIncrease,
          or: $value.levelsPerPriceIncrease,
        ),
        cakeTiersForLevels: data.get(
          #cakeTiersForLevels,
          or: $value.cakeTiersForLevels,
        ),
      );

  @override
  LinearPriceGrowthFunctionalityCopyWith<
    $R2,
    LinearPriceGrowthFunctionality,
    $Out2
  >
  $chain<$R2, $Out2>(Then<$Out2, $R2> t) =>
      _LinearPriceGrowthFunctionalityCopyWithImpl<$R2, $Out2>($value, $cast, t);
}

class FasterOvenFunctionalityMapper
    extends SubClassMapperBase<FasterOvenFunctionality> {
  FasterOvenFunctionalityMapper._();

  static FasterOvenFunctionalityMapper? _instance;
  static FasterOvenFunctionalityMapper ensureInitialized() {
    if (_instance == null) {
      MapperContainer.globals.use(
        _instance = FasterOvenFunctionalityMapper._(),
      );
      UpgradeFunctionalityMapper.ensureInitialized().addSubMapper(_instance!);
      MapperContainer.globals.useAll([DecimalMapper()]);
    }
    return _instance!;
  }

  @override
  final String id = 'FasterOvenFunctionality';

  @override
  final MappableFields<FasterOvenFunctionality> fields = const {};

  @override
  final String discriminatorKey = 'type';
  @override
  final dynamic discriminatorValue = 'FasterOvenFunctionality';
  @override
  late final ClassMapperBase superMapper =
      UpgradeFunctionalityMapper.ensureInitialized();

  static FasterOvenFunctionality _instantiate(DecodingData data) {
    return FasterOvenFunctionality();
  }

  @override
  final Function instantiate = _instantiate;

  static FasterOvenFunctionality fromMap(Map<String, dynamic> map) {
    return ensureInitialized().decodeMap<FasterOvenFunctionality>(map);
  }

  static FasterOvenFunctionality fromJson(String json) {
    return ensureInitialized().decodeJson<FasterOvenFunctionality>(json);
  }
}

mixin FasterOvenFunctionalityMappable {
  String toJson() {
    return FasterOvenFunctionalityMapper.ensureInitialized()
        .encodeJson<FasterOvenFunctionality>(this as FasterOvenFunctionality);
  }

  Map<String, dynamic> toMap() {
    return FasterOvenFunctionalityMapper.ensureInitialized()
        .encodeMap<FasterOvenFunctionality>(this as FasterOvenFunctionality);
  }

  FasterOvenFunctionalityCopyWith<
    FasterOvenFunctionality,
    FasterOvenFunctionality,
    FasterOvenFunctionality
  >
  get copyWith =>
      _FasterOvenFunctionalityCopyWithImpl<
        FasterOvenFunctionality,
        FasterOvenFunctionality
      >(this as FasterOvenFunctionality, $identity, $identity);
  @override
  String toString() {
    return FasterOvenFunctionalityMapper.ensureInitialized().stringifyValue(
      this as FasterOvenFunctionality,
    );
  }

  @override
  bool operator ==(Object other) {
    return FasterOvenFunctionalityMapper.ensureInitialized().equalsValue(
      this as FasterOvenFunctionality,
      other,
    );
  }

  @override
  int get hashCode {
    return FasterOvenFunctionalityMapper.ensureInitialized().hashValue(
      this as FasterOvenFunctionality,
    );
  }
}

extension FasterOvenFunctionalityValueCopy<$R, $Out>
    on ObjectCopyWith<$R, FasterOvenFunctionality, $Out> {
  FasterOvenFunctionalityCopyWith<$R, FasterOvenFunctionality, $Out>
  get $asFasterOvenFunctionality => $base.as(
    (v, t, t2) => _FasterOvenFunctionalityCopyWithImpl<$R, $Out>(v, t, t2),
  );
}

abstract class FasterOvenFunctionalityCopyWith<
  $R,
  $In extends FasterOvenFunctionality,
  $Out
>
    implements UpgradeFunctionalityCopyWith<$R, $In, $Out> {
  @override
  $R call();
  FasterOvenFunctionalityCopyWith<$R2, $In, $Out2> $chain<$R2, $Out2>(
    Then<$Out2, $R2> t,
  );
}

class _FasterOvenFunctionalityCopyWithImpl<$R, $Out>
    extends ClassCopyWithBase<$R, FasterOvenFunctionality, $Out>
    implements
        FasterOvenFunctionalityCopyWith<$R, FasterOvenFunctionality, $Out> {
  _FasterOvenFunctionalityCopyWithImpl(super.value, super.then, super.then2);

  @override
  late final ClassMapperBase<FasterOvenFunctionality> $mapper =
      FasterOvenFunctionalityMapper.ensureInitialized();
  @override
  $R call() => $apply(FieldCopyWithData({}));
  @override
  FasterOvenFunctionality $make(CopyWithData data) => FasterOvenFunctionality();

  @override
  FasterOvenFunctionalityCopyWith<$R2, FasterOvenFunctionality, $Out2>
  $chain<$R2, $Out2>(Then<$Out2, $R2> t) =>
      _FasterOvenFunctionalityCopyWithImpl<$R2, $Out2>($value, $cast, t);
}

class AutoOvenFunctionalityMapper
    extends SubClassMapperBase<AutoOvenFunctionality> {
  AutoOvenFunctionalityMapper._();

  static AutoOvenFunctionalityMapper? _instance;
  static AutoOvenFunctionalityMapper ensureInitialized() {
    if (_instance == null) {
      MapperContainer.globals.use(_instance = AutoOvenFunctionalityMapper._());
      UpgradeFunctionalityMapper.ensureInitialized().addSubMapper(_instance!);
      MapperContainer.globals.useAll([DecimalMapper()]);
    }
    return _instance!;
  }

  @override
  final String id = 'AutoOvenFunctionality';

  static bool _$enabled(AutoOvenFunctionality v) => v.enabled;
  static const Field<AutoOvenFunctionality, bool> _f$enabled = Field(
    'enabled',
    _$enabled,
  );

  @override
  final MappableFields<AutoOvenFunctionality> fields = const {
    #enabled: _f$enabled,
  };

  @override
  final String discriminatorKey = 'type';
  @override
  final dynamic discriminatorValue = 'AutoOvenFunctionality';
  @override
  late final ClassMapperBase superMapper =
      UpgradeFunctionalityMapper.ensureInitialized();

  static AutoOvenFunctionality _instantiate(DecodingData data) {
    return AutoOvenFunctionality(enabled: data.dec(_f$enabled));
  }

  @override
  final Function instantiate = _instantiate;

  static AutoOvenFunctionality fromMap(Map<String, dynamic> map) {
    return ensureInitialized().decodeMap<AutoOvenFunctionality>(map);
  }

  static AutoOvenFunctionality fromJson(String json) {
    return ensureInitialized().decodeJson<AutoOvenFunctionality>(json);
  }
}

mixin AutoOvenFunctionalityMappable {
  String toJson() {
    return AutoOvenFunctionalityMapper.ensureInitialized()
        .encodeJson<AutoOvenFunctionality>(this as AutoOvenFunctionality);
  }

  Map<String, dynamic> toMap() {
    return AutoOvenFunctionalityMapper.ensureInitialized()
        .encodeMap<AutoOvenFunctionality>(this as AutoOvenFunctionality);
  }

  AutoOvenFunctionalityCopyWith<
    AutoOvenFunctionality,
    AutoOvenFunctionality,
    AutoOvenFunctionality
  >
  get copyWith =>
      _AutoOvenFunctionalityCopyWithImpl<
        AutoOvenFunctionality,
        AutoOvenFunctionality
      >(this as AutoOvenFunctionality, $identity, $identity);
  @override
  String toString() {
    return AutoOvenFunctionalityMapper.ensureInitialized().stringifyValue(
      this as AutoOvenFunctionality,
    );
  }

  @override
  bool operator ==(Object other) {
    return AutoOvenFunctionalityMapper.ensureInitialized().equalsValue(
      this as AutoOvenFunctionality,
      other,
    );
  }

  @override
  int get hashCode {
    return AutoOvenFunctionalityMapper.ensureInitialized().hashValue(
      this as AutoOvenFunctionality,
    );
  }
}

extension AutoOvenFunctionalityValueCopy<$R, $Out>
    on ObjectCopyWith<$R, AutoOvenFunctionality, $Out> {
  AutoOvenFunctionalityCopyWith<$R, AutoOvenFunctionality, $Out>
  get $asAutoOvenFunctionality => $base.as(
    (v, t, t2) => _AutoOvenFunctionalityCopyWithImpl<$R, $Out>(v, t, t2),
  );
}

abstract class AutoOvenFunctionalityCopyWith<
  $R,
  $In extends AutoOvenFunctionality,
  $Out
>
    implements UpgradeFunctionalityCopyWith<$R, $In, $Out> {
  @override
  $R call({bool? enabled});
  AutoOvenFunctionalityCopyWith<$R2, $In, $Out2> $chain<$R2, $Out2>(
    Then<$Out2, $R2> t,
  );
}

class _AutoOvenFunctionalityCopyWithImpl<$R, $Out>
    extends ClassCopyWithBase<$R, AutoOvenFunctionality, $Out>
    implements AutoOvenFunctionalityCopyWith<$R, AutoOvenFunctionality, $Out> {
  _AutoOvenFunctionalityCopyWithImpl(super.value, super.then, super.then2);

  @override
  late final ClassMapperBase<AutoOvenFunctionality> $mapper =
      AutoOvenFunctionalityMapper.ensureInitialized();
  @override
  $R call({bool? enabled}) =>
      $apply(FieldCopyWithData({if (enabled != null) #enabled: enabled}));
  @override
  AutoOvenFunctionality $make(CopyWithData data) =>
      AutoOvenFunctionality(enabled: data.get(#enabled, or: $value.enabled));

  @override
  AutoOvenFunctionalityCopyWith<$R2, AutoOvenFunctionality, $Out2>
  $chain<$R2, $Out2>(Then<$Out2, $R2> t) =>
      _AutoOvenFunctionalityCopyWithImpl<$R2, $Out2>($value, $cast, t);
}

class DenseIngredientFunctionalityMapper
    extends SubClassMapperBase<DenseIngredientFunctionality> {
  DenseIngredientFunctionalityMapper._();

  static DenseIngredientFunctionalityMapper? _instance;
  static DenseIngredientFunctionalityMapper ensureInitialized() {
    if (_instance == null) {
      MapperContainer.globals.use(
        _instance = DenseIngredientFunctionalityMapper._(),
      );
      UpgradeFunctionalityMapper.ensureInitialized().addSubMapper(_instance!);
      MapperContainer.globals.useAll([DecimalMapper()]);
    }
    return _instance!;
  }

  @override
  final String id = 'DenseIngredientFunctionality';

  static String _$ingredientId(DenseIngredientFunctionality v) =>
      v.ingredientId;
  static const Field<DenseIngredientFunctionality, String> _f$ingredientId =
      Field('ingredientId', _$ingredientId);
  static Map<int, Map<int, Decimal>> _$requirementDecrementPerCakeTier(
    DenseIngredientFunctionality v,
  ) => v.requirementDecrementPerCakeTier;
  static const Field<DenseIngredientFunctionality, Map<int, Map<int, Decimal>>>
  _f$requirementDecrementPerCakeTier = Field(
    'requirementDecrementPerCakeTier',
    _$requirementDecrementPerCakeTier,
    hook: IntIntDecimalMapHook(),
  );

  @override
  final MappableFields<DenseIngredientFunctionality> fields = const {
    #ingredientId: _f$ingredientId,
    #requirementDecrementPerCakeTier: _f$requirementDecrementPerCakeTier,
  };

  @override
  final String discriminatorKey = 'type';
  @override
  final dynamic discriminatorValue = 'DenseIngredientFunctionality';
  @override
  late final ClassMapperBase superMapper =
      UpgradeFunctionalityMapper.ensureInitialized();

  static DenseIngredientFunctionality _instantiate(DecodingData data) {
    return DenseIngredientFunctionality(
      ingredientId: data.dec(_f$ingredientId),
      requirementDecrementPerCakeTier: data.dec(
        _f$requirementDecrementPerCakeTier,
      ),
    );
  }

  @override
  final Function instantiate = _instantiate;

  static DenseIngredientFunctionality fromMap(Map<String, dynamic> map) {
    return ensureInitialized().decodeMap<DenseIngredientFunctionality>(map);
  }

  static DenseIngredientFunctionality fromJson(String json) {
    return ensureInitialized().decodeJson<DenseIngredientFunctionality>(json);
  }
}

mixin DenseIngredientFunctionalityMappable {
  String toJson() {
    return DenseIngredientFunctionalityMapper.ensureInitialized()
        .encodeJson<DenseIngredientFunctionality>(
          this as DenseIngredientFunctionality,
        );
  }

  Map<String, dynamic> toMap() {
    return DenseIngredientFunctionalityMapper.ensureInitialized()
        .encodeMap<DenseIngredientFunctionality>(
          this as DenseIngredientFunctionality,
        );
  }

  DenseIngredientFunctionalityCopyWith<
    DenseIngredientFunctionality,
    DenseIngredientFunctionality,
    DenseIngredientFunctionality
  >
  get copyWith =>
      _DenseIngredientFunctionalityCopyWithImpl<
        DenseIngredientFunctionality,
        DenseIngredientFunctionality
      >(this as DenseIngredientFunctionality, $identity, $identity);
  @override
  String toString() {
    return DenseIngredientFunctionalityMapper.ensureInitialized()
        .stringifyValue(this as DenseIngredientFunctionality);
  }

  @override
  bool operator ==(Object other) {
    return DenseIngredientFunctionalityMapper.ensureInitialized().equalsValue(
      this as DenseIngredientFunctionality,
      other,
    );
  }

  @override
  int get hashCode {
    return DenseIngredientFunctionalityMapper.ensureInitialized().hashValue(
      this as DenseIngredientFunctionality,
    );
  }
}

extension DenseIngredientFunctionalityValueCopy<$R, $Out>
    on ObjectCopyWith<$R, DenseIngredientFunctionality, $Out> {
  DenseIngredientFunctionalityCopyWith<$R, DenseIngredientFunctionality, $Out>
  get $asDenseIngredientFunctionality => $base.as(
    (v, t, t2) => _DenseIngredientFunctionalityCopyWithImpl<$R, $Out>(v, t, t2),
  );
}

abstract class DenseIngredientFunctionalityCopyWith<
  $R,
  $In extends DenseIngredientFunctionality,
  $Out
>
    implements UpgradeFunctionalityCopyWith<$R, $In, $Out> {
  MapCopyWith<
    $R,
    int,
    Map<int, Decimal>,
    ObjectCopyWith<$R, Map<int, Decimal>, Map<int, Decimal>>
  >
  get requirementDecrementPerCakeTier;
  @override
  $R call({
    String? ingredientId,
    Map<int, Map<int, Decimal>>? requirementDecrementPerCakeTier,
  });
  DenseIngredientFunctionalityCopyWith<$R2, $In, $Out2> $chain<$R2, $Out2>(
    Then<$Out2, $R2> t,
  );
}

class _DenseIngredientFunctionalityCopyWithImpl<$R, $Out>
    extends ClassCopyWithBase<$R, DenseIngredientFunctionality, $Out>
    implements
        DenseIngredientFunctionalityCopyWith<
          $R,
          DenseIngredientFunctionality,
          $Out
        > {
  _DenseIngredientFunctionalityCopyWithImpl(
    super.value,
    super.then,
    super.then2,
  );

  @override
  late final ClassMapperBase<DenseIngredientFunctionality> $mapper =
      DenseIngredientFunctionalityMapper.ensureInitialized();
  @override
  MapCopyWith<
    $R,
    int,
    Map<int, Decimal>,
    ObjectCopyWith<$R, Map<int, Decimal>, Map<int, Decimal>>
  >
  get requirementDecrementPerCakeTier => MapCopyWith(
    $value.requirementDecrementPerCakeTier,
    (v, t) => ObjectCopyWith(v, $identity, t),
    (v) => call(requirementDecrementPerCakeTier: v),
  );
  @override
  $R call({
    String? ingredientId,
    Map<int, Map<int, Decimal>>? requirementDecrementPerCakeTier,
  }) => $apply(
    FieldCopyWithData({
      if (ingredientId != null) #ingredientId: ingredientId,
      if (requirementDecrementPerCakeTier != null)
        #requirementDecrementPerCakeTier: requirementDecrementPerCakeTier,
    }),
  );
  @override
  DenseIngredientFunctionality $make(CopyWithData data) =>
      DenseIngredientFunctionality(
        ingredientId: data.get(#ingredientId, or: $value.ingredientId),
        requirementDecrementPerCakeTier: data.get(
          #requirementDecrementPerCakeTier,
          or: $value.requirementDecrementPerCakeTier,
        ),
      );

  @override
  DenseIngredientFunctionalityCopyWith<$R2, DenseIngredientFunctionality, $Out2>
  $chain<$R2, $Out2>(Then<$Out2, $R2> t) =>
      _DenseIngredientFunctionalityCopyWithImpl<$R2, $Out2>($value, $cast, t);
}

class CheaperIngredientFunctionalityMapper
    extends SubClassMapperBase<CheaperIngredientFunctionality> {
  CheaperIngredientFunctionalityMapper._();

  static CheaperIngredientFunctionalityMapper? _instance;
  static CheaperIngredientFunctionalityMapper ensureInitialized() {
    if (_instance == null) {
      MapperContainer.globals.use(
        _instance = CheaperIngredientFunctionalityMapper._(),
      );
      UpgradeFunctionalityMapper.ensureInitialized().addSubMapper(_instance!);
      MapperContainer.globals.useAll([DecimalMapper()]);
    }
    return _instance!;
  }

  @override
  final String id = 'CheaperIngredientFunctionality';

  static String _$ingredientId(CheaperIngredientFunctionality v) =>
      v.ingredientId;
  static const Field<CheaperIngredientFunctionality, String> _f$ingredientId =
      Field('ingredientId', _$ingredientId);
  static Decimal _$priceDivisor(CheaperIngredientFunctionality v) =>
      v.priceDivisor;
  static const Field<CheaperIngredientFunctionality, Decimal> _f$priceDivisor =
      Field('priceDivisor', _$priceDivisor);
  static Decimal _$increaseSlopeDivisor(CheaperIngredientFunctionality v) =>
      v.increaseSlopeDivisor;
  static const Field<CheaperIngredientFunctionality, Decimal>
  _f$increaseSlopeDivisor = Field(
    'increaseSlopeDivisor',
    _$increaseSlopeDivisor,
  );

  @override
  final MappableFields<CheaperIngredientFunctionality> fields = const {
    #ingredientId: _f$ingredientId,
    #priceDivisor: _f$priceDivisor,
    #increaseSlopeDivisor: _f$increaseSlopeDivisor,
  };

  @override
  final String discriminatorKey = 'type';
  @override
  final dynamic discriminatorValue = 'CheaperIngredientFunctionality';
  @override
  late final ClassMapperBase superMapper =
      UpgradeFunctionalityMapper.ensureInitialized();

  static CheaperIngredientFunctionality _instantiate(DecodingData data) {
    return CheaperIngredientFunctionality(
      ingredientId: data.dec(_f$ingredientId),
      priceDivisor: data.dec(_f$priceDivisor),
      increaseSlopeDivisor: data.dec(_f$increaseSlopeDivisor),
    );
  }

  @override
  final Function instantiate = _instantiate;

  static CheaperIngredientFunctionality fromMap(Map<String, dynamic> map) {
    return ensureInitialized().decodeMap<CheaperIngredientFunctionality>(map);
  }

  static CheaperIngredientFunctionality fromJson(String json) {
    return ensureInitialized().decodeJson<CheaperIngredientFunctionality>(json);
  }
}

mixin CheaperIngredientFunctionalityMappable {
  String toJson() {
    return CheaperIngredientFunctionalityMapper.ensureInitialized()
        .encodeJson<CheaperIngredientFunctionality>(
          this as CheaperIngredientFunctionality,
        );
  }

  Map<String, dynamic> toMap() {
    return CheaperIngredientFunctionalityMapper.ensureInitialized()
        .encodeMap<CheaperIngredientFunctionality>(
          this as CheaperIngredientFunctionality,
        );
  }

  CheaperIngredientFunctionalityCopyWith<
    CheaperIngredientFunctionality,
    CheaperIngredientFunctionality,
    CheaperIngredientFunctionality
  >
  get copyWith =>
      _CheaperIngredientFunctionalityCopyWithImpl<
        CheaperIngredientFunctionality,
        CheaperIngredientFunctionality
      >(this as CheaperIngredientFunctionality, $identity, $identity);
  @override
  String toString() {
    return CheaperIngredientFunctionalityMapper.ensureInitialized()
        .stringifyValue(this as CheaperIngredientFunctionality);
  }

  @override
  bool operator ==(Object other) {
    return CheaperIngredientFunctionalityMapper.ensureInitialized().equalsValue(
      this as CheaperIngredientFunctionality,
      other,
    );
  }

  @override
  int get hashCode {
    return CheaperIngredientFunctionalityMapper.ensureInitialized().hashValue(
      this as CheaperIngredientFunctionality,
    );
  }
}

extension CheaperIngredientFunctionalityValueCopy<$R, $Out>
    on ObjectCopyWith<$R, CheaperIngredientFunctionality, $Out> {
  CheaperIngredientFunctionalityCopyWith<
    $R,
    CheaperIngredientFunctionality,
    $Out
  >
  get $asCheaperIngredientFunctionality => $base.as(
    (v, t, t2) =>
        _CheaperIngredientFunctionalityCopyWithImpl<$R, $Out>(v, t, t2),
  );
}

abstract class CheaperIngredientFunctionalityCopyWith<
  $R,
  $In extends CheaperIngredientFunctionality,
  $Out
>
    implements UpgradeFunctionalityCopyWith<$R, $In, $Out> {
  @override
  $R call({
    String? ingredientId,
    Decimal? priceDivisor,
    Decimal? increaseSlopeDivisor,
  });
  CheaperIngredientFunctionalityCopyWith<$R2, $In, $Out2> $chain<$R2, $Out2>(
    Then<$Out2, $R2> t,
  );
}

class _CheaperIngredientFunctionalityCopyWithImpl<$R, $Out>
    extends ClassCopyWithBase<$R, CheaperIngredientFunctionality, $Out>
    implements
        CheaperIngredientFunctionalityCopyWith<
          $R,
          CheaperIngredientFunctionality,
          $Out
        > {
  _CheaperIngredientFunctionalityCopyWithImpl(
    super.value,
    super.then,
    super.then2,
  );

  @override
  late final ClassMapperBase<CheaperIngredientFunctionality> $mapper =
      CheaperIngredientFunctionalityMapper.ensureInitialized();
  @override
  $R call({
    String? ingredientId,
    Decimal? priceDivisor,
    Decimal? increaseSlopeDivisor,
  }) => $apply(
    FieldCopyWithData({
      if (ingredientId != null) #ingredientId: ingredientId,
      if (priceDivisor != null) #priceDivisor: priceDivisor,
      if (increaseSlopeDivisor != null)
        #increaseSlopeDivisor: increaseSlopeDivisor,
    }),
  );
  @override
  CheaperIngredientFunctionality $make(CopyWithData data) =>
      CheaperIngredientFunctionality(
        ingredientId: data.get(#ingredientId, or: $value.ingredientId),
        priceDivisor: data.get(#priceDivisor, or: $value.priceDivisor),
        increaseSlopeDivisor: data.get(
          #increaseSlopeDivisor,
          or: $value.increaseSlopeDivisor,
        ),
      );

  @override
  CheaperIngredientFunctionalityCopyWith<
    $R2,
    CheaperIngredientFunctionality,
    $Out2
  >
  $chain<$R2, $Out2>(Then<$Out2, $R2> t) =>
      _CheaperIngredientFunctionalityCopyWithImpl<$R2, $Out2>($value, $cast, t);
}

