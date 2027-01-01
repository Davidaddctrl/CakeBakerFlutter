// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
// ignore_for_file: type=lint
// ignore_for_file: invalid_use_of_protected_member
// ignore_for_file: unused_element, unnecessary_cast, override_on_non_overriding_member
// ignore_for_file: strict_raw_type, inference_failure_on_untyped_parameter

part of 'order_cake_settings.dart';

class OrderCakeConfigMapper extends ClassMapperBase<OrderCakeConfig> {
  OrderCakeConfigMapper._();

  static OrderCakeConfigMapper? _instance;
  static OrderCakeConfigMapper ensureInitialized() {
    if (_instance == null) {
      MapperContainer.globals.use(_instance = OrderCakeConfigMapper._());
    }
    return _instance!;
  }

  @override
  final String id = 'OrderCakeConfig';

  static double _$allocatedTimeMax(OrderCakeConfig v) => v.allocatedTimeMax;
  static const Field<OrderCakeConfig, double> _f$allocatedTimeMax = Field(
    'allocatedTimeMax',
    _$allocatedTimeMax,
  );
  static double _$allocatedTimeMin(OrderCakeConfig v) => v.allocatedTimeMin;
  static const Field<OrderCakeConfig, double> _f$allocatedTimeMin = Field(
    'allocatedTimeMin',
    _$allocatedTimeMin,
  );
  static double _$saleMaxChange(OrderCakeConfig v) => v.saleMaxChange;
  static const Field<OrderCakeConfig, double> _f$saleMaxChange = Field(
    'saleMaxChange',
    _$saleMaxChange,
  );
  static double _$saleMinChange(OrderCakeConfig v) => v.saleMinChange;
  static const Field<OrderCakeConfig, double> _f$saleMinChange = Field(
    'saleMinChange',
    _$saleMinChange,
  );
  static int _$maxAmount(OrderCakeConfig v) => v.maxAmount;
  static const Field<OrderCakeConfig, int> _f$maxAmount = Field(
    'maxAmount',
    _$maxAmount,
  );
  static double _$waitTimeMax(OrderCakeConfig v) => v.waitTimeMax;
  static const Field<OrderCakeConfig, double> _f$waitTimeMax = Field(
    'waitTimeMax',
    _$waitTimeMax,
  );
  static double _$waitTimeMin(OrderCakeConfig v) => v.waitTimeMin;
  static const Field<OrderCakeConfig, double> _f$waitTimeMin = Field(
    'waitTimeMin',
    _$waitTimeMin,
  );
  static int _$maxFulfilledCustomerSatisfaction(OrderCakeConfig v) =>
      v.maxFulfilledCustomerSatisfaction;
  static const Field<OrderCakeConfig, int> _f$maxFulfilledCustomerSatisfaction =
      Field(
        'maxFulfilledCustomerSatisfaction',
        _$maxFulfilledCustomerSatisfaction,
      );
  static int _$minFulfilledCustomerSatisfaction(OrderCakeConfig v) =>
      v.minFulfilledCustomerSatisfaction;
  static const Field<OrderCakeConfig, int> _f$minFulfilledCustomerSatisfaction =
      Field(
        'minFulfilledCustomerSatisfaction',
        _$minFulfilledCustomerSatisfaction,
      );
  static int _$maxUnfulfilledCustomerSatisfaction(OrderCakeConfig v) =>
      v.maxUnfulfilledCustomerSatisfaction;
  static const Field<OrderCakeConfig, int>
  _f$maxUnfulfilledCustomerSatisfaction = Field(
    'maxUnfulfilledCustomerSatisfaction',
    _$maxUnfulfilledCustomerSatisfaction,
  );
  static int _$minUnfulfilledCustomerSatisfaction(OrderCakeConfig v) =>
      v.minUnfulfilledCustomerSatisfaction;
  static const Field<OrderCakeConfig, int>
  _f$minUnfulfilledCustomerSatisfaction = Field(
    'minUnfulfilledCustomerSatisfaction',
    _$minUnfulfilledCustomerSatisfaction,
  );

  @override
  final MappableFields<OrderCakeConfig> fields = const {
    #allocatedTimeMax: _f$allocatedTimeMax,
    #allocatedTimeMin: _f$allocatedTimeMin,
    #saleMaxChange: _f$saleMaxChange,
    #saleMinChange: _f$saleMinChange,
    #maxAmount: _f$maxAmount,
    #waitTimeMax: _f$waitTimeMax,
    #waitTimeMin: _f$waitTimeMin,
    #maxFulfilledCustomerSatisfaction: _f$maxFulfilledCustomerSatisfaction,
    #minFulfilledCustomerSatisfaction: _f$minFulfilledCustomerSatisfaction,
    #maxUnfulfilledCustomerSatisfaction: _f$maxUnfulfilledCustomerSatisfaction,
    #minUnfulfilledCustomerSatisfaction: _f$minUnfulfilledCustomerSatisfaction,
  };

  static OrderCakeConfig _instantiate(DecodingData data) {
    return OrderCakeConfig(
      allocatedTimeMax: data.dec(_f$allocatedTimeMax),
      allocatedTimeMin: data.dec(_f$allocatedTimeMin),
      saleMaxChange: data.dec(_f$saleMaxChange),
      saleMinChange: data.dec(_f$saleMinChange),
      maxAmount: data.dec(_f$maxAmount),
      waitTimeMax: data.dec(_f$waitTimeMax),
      waitTimeMin: data.dec(_f$waitTimeMin),
      maxFulfilledCustomerSatisfaction: data.dec(
        _f$maxFulfilledCustomerSatisfaction,
      ),
      minFulfilledCustomerSatisfaction: data.dec(
        _f$minFulfilledCustomerSatisfaction,
      ),
      maxUnfulfilledCustomerSatisfaction: data.dec(
        _f$maxUnfulfilledCustomerSatisfaction,
      ),
      minUnfulfilledCustomerSatisfaction: data.dec(
        _f$minUnfulfilledCustomerSatisfaction,
      ),
    );
  }

  @override
  final Function instantiate = _instantiate;

  static OrderCakeConfig fromMap(Map<String, dynamic> map) {
    return ensureInitialized().decodeMap<OrderCakeConfig>(map);
  }

  static OrderCakeConfig fromJson(String json) {
    return ensureInitialized().decodeJson<OrderCakeConfig>(json);
  }
}

mixin OrderCakeConfigMappable {
  String toJson() {
    return OrderCakeConfigMapper.ensureInitialized()
        .encodeJson<OrderCakeConfig>(this as OrderCakeConfig);
  }

  Map<String, dynamic> toMap() {
    return OrderCakeConfigMapper.ensureInitialized().encodeMap<OrderCakeConfig>(
      this as OrderCakeConfig,
    );
  }

  OrderCakeConfigCopyWith<OrderCakeConfig, OrderCakeConfig, OrderCakeConfig>
  get copyWith =>
      _OrderCakeConfigCopyWithImpl<OrderCakeConfig, OrderCakeConfig>(
        this as OrderCakeConfig,
        $identity,
        $identity,
      );
  @override
  String toString() {
    return OrderCakeConfigMapper.ensureInitialized().stringifyValue(
      this as OrderCakeConfig,
    );
  }

  @override
  bool operator ==(Object other) {
    return OrderCakeConfigMapper.ensureInitialized().equalsValue(
      this as OrderCakeConfig,
      other,
    );
  }

  @override
  int get hashCode {
    return OrderCakeConfigMapper.ensureInitialized().hashValue(
      this as OrderCakeConfig,
    );
  }
}

extension OrderCakeConfigValueCopy<$R, $Out>
    on ObjectCopyWith<$R, OrderCakeConfig, $Out> {
  OrderCakeConfigCopyWith<$R, OrderCakeConfig, $Out> get $asOrderCakeConfig =>
      $base.as((v, t, t2) => _OrderCakeConfigCopyWithImpl<$R, $Out>(v, t, t2));
}

abstract class OrderCakeConfigCopyWith<$R, $In extends OrderCakeConfig, $Out>
    implements ClassCopyWith<$R, $In, $Out> {
  $R call({
    double? allocatedTimeMax,
    double? allocatedTimeMin,
    double? saleMaxChange,
    double? saleMinChange,
    int? maxAmount,
    double? waitTimeMax,
    double? waitTimeMin,
    int? maxFulfilledCustomerSatisfaction,
    int? minFulfilledCustomerSatisfaction,
    int? maxUnfulfilledCustomerSatisfaction,
    int? minUnfulfilledCustomerSatisfaction,
  });
  OrderCakeConfigCopyWith<$R2, $In, $Out2> $chain<$R2, $Out2>(
    Then<$Out2, $R2> t,
  );
}

class _OrderCakeConfigCopyWithImpl<$R, $Out>
    extends ClassCopyWithBase<$R, OrderCakeConfig, $Out>
    implements OrderCakeConfigCopyWith<$R, OrderCakeConfig, $Out> {
  _OrderCakeConfigCopyWithImpl(super.value, super.then, super.then2);

  @override
  late final ClassMapperBase<OrderCakeConfig> $mapper =
      OrderCakeConfigMapper.ensureInitialized();
  @override
  $R call({
    double? allocatedTimeMax,
    double? allocatedTimeMin,
    double? saleMaxChange,
    double? saleMinChange,
    int? maxAmount,
    double? waitTimeMax,
    double? waitTimeMin,
    int? maxFulfilledCustomerSatisfaction,
    int? minFulfilledCustomerSatisfaction,
    int? maxUnfulfilledCustomerSatisfaction,
    int? minUnfulfilledCustomerSatisfaction,
  }) => $apply(
    FieldCopyWithData({
      if (allocatedTimeMax != null) #allocatedTimeMax: allocatedTimeMax,
      if (allocatedTimeMin != null) #allocatedTimeMin: allocatedTimeMin,
      if (saleMaxChange != null) #saleMaxChange: saleMaxChange,
      if (saleMinChange != null) #saleMinChange: saleMinChange,
      if (maxAmount != null) #maxAmount: maxAmount,
      if (waitTimeMax != null) #waitTimeMax: waitTimeMax,
      if (waitTimeMin != null) #waitTimeMin: waitTimeMin,
      if (maxFulfilledCustomerSatisfaction != null)
        #maxFulfilledCustomerSatisfaction: maxFulfilledCustomerSatisfaction,
      if (minFulfilledCustomerSatisfaction != null)
        #minFulfilledCustomerSatisfaction: minFulfilledCustomerSatisfaction,
      if (maxUnfulfilledCustomerSatisfaction != null)
        #maxUnfulfilledCustomerSatisfaction: maxUnfulfilledCustomerSatisfaction,
      if (minUnfulfilledCustomerSatisfaction != null)
        #minUnfulfilledCustomerSatisfaction: minUnfulfilledCustomerSatisfaction,
    }),
  );
  @override
  OrderCakeConfig $make(CopyWithData data) => OrderCakeConfig(
    allocatedTimeMax: data.get(#allocatedTimeMax, or: $value.allocatedTimeMax),
    allocatedTimeMin: data.get(#allocatedTimeMin, or: $value.allocatedTimeMin),
    saleMaxChange: data.get(#saleMaxChange, or: $value.saleMaxChange),
    saleMinChange: data.get(#saleMinChange, or: $value.saleMinChange),
    maxAmount: data.get(#maxAmount, or: $value.maxAmount),
    waitTimeMax: data.get(#waitTimeMax, or: $value.waitTimeMax),
    waitTimeMin: data.get(#waitTimeMin, or: $value.waitTimeMin),
    maxFulfilledCustomerSatisfaction: data.get(
      #maxFulfilledCustomerSatisfaction,
      or: $value.maxFulfilledCustomerSatisfaction,
    ),
    minFulfilledCustomerSatisfaction: data.get(
      #minFulfilledCustomerSatisfaction,
      or: $value.minFulfilledCustomerSatisfaction,
    ),
    maxUnfulfilledCustomerSatisfaction: data.get(
      #maxUnfulfilledCustomerSatisfaction,
      or: $value.maxUnfulfilledCustomerSatisfaction,
    ),
    minUnfulfilledCustomerSatisfaction: data.get(
      #minUnfulfilledCustomerSatisfaction,
      or: $value.minUnfulfilledCustomerSatisfaction,
    ),
  );

  @override
  OrderCakeConfigCopyWith<$R2, OrderCakeConfig, $Out2> $chain<$R2, $Out2>(
    Then<$Out2, $R2> t,
  ) => _OrderCakeConfigCopyWithImpl<$R2, $Out2>($value, $cast, t);
}

