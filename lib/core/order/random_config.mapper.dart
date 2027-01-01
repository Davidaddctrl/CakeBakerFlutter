// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
// ignore_for_file: type=lint
// ignore_for_file: invalid_use_of_protected_member
// ignore_for_file: unused_element, unnecessary_cast, override_on_non_overriding_member
// ignore_for_file: strict_raw_type, inference_failure_on_untyped_parameter

part of 'random_config.dart';

class RandomConfigMapper extends ClassMapperBase<RandomConfig> {
  RandomConfigMapper._();

  static RandomConfigMapper? _instance;
  static RandomConfigMapper ensureInitialized() {
    if (_instance == null) {
      MapperContainer.globals.use(_instance = RandomConfigMapper._());
    }
    return _instance!;
  }

  @override
  final String id = 'RandomConfig';

  static double _$minWeight(RandomConfig v) => v.minWeight;
  static const Field<RandomConfig, double> _f$minWeight = Field(
    'minWeight',
    _$minWeight,
  );
  static double _$maxWeight(RandomConfig v) => v.maxWeight;
  static const Field<RandomConfig, double> _f$maxWeight = Field(
    'maxWeight',
    _$maxWeight,
  );
  static double _$weightBias(RandomConfig v) => v.weightBias;
  static const Field<RandomConfig, double> _f$weightBias = Field(
    'weightBias',
    _$weightBias,
  );

  @override
  final MappableFields<RandomConfig> fields = const {
    #minWeight: _f$minWeight,
    #maxWeight: _f$maxWeight,
    #weightBias: _f$weightBias,
  };

  static RandomConfig _instantiate(DecodingData data) {
    return RandomConfig(
      minWeight: data.dec(_f$minWeight),
      maxWeight: data.dec(_f$maxWeight),
      weightBias: data.dec(_f$weightBias),
    );
  }

  @override
  final Function instantiate = _instantiate;

  static RandomConfig fromMap(Map<String, dynamic> map) {
    return ensureInitialized().decodeMap<RandomConfig>(map);
  }

  static RandomConfig fromJson(String json) {
    return ensureInitialized().decodeJson<RandomConfig>(json);
  }
}

mixin RandomConfigMappable {
  String toJson() {
    return RandomConfigMapper.ensureInitialized().encodeJson<RandomConfig>(
      this as RandomConfig,
    );
  }

  Map<String, dynamic> toMap() {
    return RandomConfigMapper.ensureInitialized().encodeMap<RandomConfig>(
      this as RandomConfig,
    );
  }

  RandomConfigCopyWith<RandomConfig, RandomConfig, RandomConfig> get copyWith =>
      _RandomConfigCopyWithImpl<RandomConfig, RandomConfig>(
        this as RandomConfig,
        $identity,
        $identity,
      );
  @override
  String toString() {
    return RandomConfigMapper.ensureInitialized().stringifyValue(
      this as RandomConfig,
    );
  }

  @override
  bool operator ==(Object other) {
    return RandomConfigMapper.ensureInitialized().equalsValue(
      this as RandomConfig,
      other,
    );
  }

  @override
  int get hashCode {
    return RandomConfigMapper.ensureInitialized().hashValue(
      this as RandomConfig,
    );
  }
}

extension RandomConfigValueCopy<$R, $Out>
    on ObjectCopyWith<$R, RandomConfig, $Out> {
  RandomConfigCopyWith<$R, RandomConfig, $Out> get $asRandomConfig =>
      $base.as((v, t, t2) => _RandomConfigCopyWithImpl<$R, $Out>(v, t, t2));
}

abstract class RandomConfigCopyWith<$R, $In extends RandomConfig, $Out>
    implements ClassCopyWith<$R, $In, $Out> {
  $R call({double? minWeight, double? maxWeight, double? weightBias});
  RandomConfigCopyWith<$R2, $In, $Out2> $chain<$R2, $Out2>(Then<$Out2, $R2> t);
}

class _RandomConfigCopyWithImpl<$R, $Out>
    extends ClassCopyWithBase<$R, RandomConfig, $Out>
    implements RandomConfigCopyWith<$R, RandomConfig, $Out> {
  _RandomConfigCopyWithImpl(super.value, super.then, super.then2);

  @override
  late final ClassMapperBase<RandomConfig> $mapper =
      RandomConfigMapper.ensureInitialized();
  @override
  $R call({double? minWeight, double? maxWeight, double? weightBias}) => $apply(
    FieldCopyWithData({
      if (minWeight != null) #minWeight: minWeight,
      if (maxWeight != null) #maxWeight: maxWeight,
      if (weightBias != null) #weightBias: weightBias,
    }),
  );
  @override
  RandomConfig $make(CopyWithData data) => RandomConfig(
    minWeight: data.get(#minWeight, or: $value.minWeight),
    maxWeight: data.get(#maxWeight, or: $value.maxWeight),
    weightBias: data.get(#weightBias, or: $value.weightBias),
  );

  @override
  RandomConfigCopyWith<$R2, RandomConfig, $Out2> $chain<$R2, $Out2>(
    Then<$Out2, $R2> t,
  ) => _RandomConfigCopyWithImpl<$R2, $Out2>($value, $cast, t);
}

