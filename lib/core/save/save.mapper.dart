// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
// ignore_for_file: type=lint
// ignore_for_file: invalid_use_of_protected_member
// ignore_for_file: unused_element, unnecessary_cast, override_on_non_overriding_member
// ignore_for_file: strict_raw_type, inference_failure_on_untyped_parameter

part of 'save.dart';

class SaveMapper extends ClassMapperBase<Save> {
  SaveMapper._();

  static SaveMapper? _instance;
  static SaveMapper ensureInitialized() {
    if (_instance == null) {
      MapperContainer.globals.use(_instance = SaveMapper._());
      ItemMapper.ensureInitialized();
      OrderCakeConfigMapper.ensureInitialized();
      CakeOrderMapper.ensureInitialized();
      RandomConfigMapper.ensureInitialized();
      OvenStateMapper.ensureInitialized();
      UpgradeMapper.ensureInitialized();
    }
    return _instance!;
  }

  @override
  final String id = 'Save';

  static List<Item> _$items(Save v) => v.items;
  static const Field<Save, List<Item>> _f$items = Field('items', _$items);
  static int _$customerSatisfaction(Save v) => v.customerSatisfaction;
  static const Field<Save, int> _f$customerSatisfaction = Field(
    'customerSatisfaction',
    _$customerSatisfaction,
  );
  static bool _$isFirstOrder(Save v) => v.isFirstOrder;
  static const Field<Save, bool> _f$isFirstOrder = Field(
    'isFirstOrder',
    _$isFirstOrder,
  );
  static Map<int, double> _$newOrderTimers(Save v) => v.newOrderTimers;
  static const Field<Save, Map<int, double>> _f$newOrderTimers = Field(
    'newOrderTimers',
    _$newOrderTimers,
    hook: IntDoubleMapHook(),
  );
  static Map<int, OrderCakeConfig> _$orderCakeConfigs(Save v) =>
      v.orderCakeConfigs;
  static const Field<Save, Map<int, OrderCakeConfig>> _f$orderCakeConfigs =
      Field(
        'orderCakeConfigs',
        _$orderCakeConfigs,
        hook: IntOrderCakeConfigMapHook(),
      );
  static List<CakeOrder> _$orders(Save v) => v.orders;
  static const Field<Save, List<CakeOrder>> _f$orders = Field(
    'orders',
    _$orders,
  );
  static RandomConfig _$randomConfig(Save v) => v.randomConfig;
  static const Field<Save, RandomConfig> _f$randomConfig = Field(
    'randomConfig',
    _$randomConfig,
  );
  static OvenState _$ovenState(Save v) => v.ovenState;
  static const Field<Save, OvenState> _f$ovenState = Field(
    'ovenState',
    _$ovenState,
  );
  static List<Upgrade> _$upgrades(Save v) => v.upgrades;
  static const Field<Save, List<Upgrade>> _f$upgrades = Field(
    'upgrades',
    _$upgrades,
  );

  @override
  final MappableFields<Save> fields = const {
    #items: _f$items,
    #customerSatisfaction: _f$customerSatisfaction,
    #isFirstOrder: _f$isFirstOrder,
    #newOrderTimers: _f$newOrderTimers,
    #orderCakeConfigs: _f$orderCakeConfigs,
    #orders: _f$orders,
    #randomConfig: _f$randomConfig,
    #ovenState: _f$ovenState,
    #upgrades: _f$upgrades,
  };

  static Save _instantiate(DecodingData data) {
    return Save(
      items: data.dec(_f$items),
      customerSatisfaction: data.dec(_f$customerSatisfaction),
      isFirstOrder: data.dec(_f$isFirstOrder),
      newOrderTimers: data.dec(_f$newOrderTimers),
      orderCakeConfigs: data.dec(_f$orderCakeConfigs),
      orders: data.dec(_f$orders),
      randomConfig: data.dec(_f$randomConfig),
      ovenState: data.dec(_f$ovenState),
      upgrades: data.dec(_f$upgrades),
    );
  }

  @override
  final Function instantiate = _instantiate;

  static Save fromMap(Map<String, dynamic> map) {
    return ensureInitialized().decodeMap<Save>(map);
  }

  static Save fromJson(String json) {
    return ensureInitialized().decodeJson<Save>(json);
  }
}

mixin SaveMappable {
  String toJson() {
    return SaveMapper.ensureInitialized().encodeJson<Save>(this as Save);
  }

  Map<String, dynamic> toMap() {
    return SaveMapper.ensureInitialized().encodeMap<Save>(this as Save);
  }

  SaveCopyWith<Save, Save, Save> get copyWith =>
      _SaveCopyWithImpl<Save, Save>(this as Save, $identity, $identity);
  @override
  String toString() {
    return SaveMapper.ensureInitialized().stringifyValue(this as Save);
  }

  @override
  bool operator ==(Object other) {
    return SaveMapper.ensureInitialized().equalsValue(this as Save, other);
  }

  @override
  int get hashCode {
    return SaveMapper.ensureInitialized().hashValue(this as Save);
  }
}

extension SaveValueCopy<$R, $Out> on ObjectCopyWith<$R, Save, $Out> {
  SaveCopyWith<$R, Save, $Out> get $asSave =>
      $base.as((v, t, t2) => _SaveCopyWithImpl<$R, $Out>(v, t, t2));
}

abstract class SaveCopyWith<$R, $In extends Save, $Out>
    implements ClassCopyWith<$R, $In, $Out> {
  ListCopyWith<$R, Item, ItemCopyWith<$R, Item, Item>> get items;
  MapCopyWith<$R, int, double, ObjectCopyWith<$R, double, double>>
  get newOrderTimers;
  MapCopyWith<
    $R,
    int,
    OrderCakeConfig,
    OrderCakeConfigCopyWith<$R, OrderCakeConfig, OrderCakeConfig>
  >
  get orderCakeConfigs;
  ListCopyWith<$R, CakeOrder, CakeOrderCopyWith<$R, CakeOrder, CakeOrder>>
  get orders;
  RandomConfigCopyWith<$R, RandomConfig, RandomConfig> get randomConfig;
  ListCopyWith<$R, Upgrade, ObjectCopyWith<$R, Upgrade, Upgrade>> get upgrades;
  $R call({
    List<Item>? items,
    int? customerSatisfaction,
    bool? isFirstOrder,
    Map<int, double>? newOrderTimers,
    Map<int, OrderCakeConfig>? orderCakeConfigs,
    List<CakeOrder>? orders,
    RandomConfig? randomConfig,
    OvenState? ovenState,
    List<Upgrade>? upgrades,
  });
  SaveCopyWith<$R2, $In, $Out2> $chain<$R2, $Out2>(Then<$Out2, $R2> t);
}

class _SaveCopyWithImpl<$R, $Out> extends ClassCopyWithBase<$R, Save, $Out>
    implements SaveCopyWith<$R, Save, $Out> {
  _SaveCopyWithImpl(super.value, super.then, super.then2);

  @override
  late final ClassMapperBase<Save> $mapper = SaveMapper.ensureInitialized();
  @override
  ListCopyWith<$R, Item, ItemCopyWith<$R, Item, Item>> get items =>
      ListCopyWith(
        $value.items,
        (v, t) => v.copyWith.$chain(t),
        (v) => call(items: v),
      );
  @override
  MapCopyWith<$R, int, double, ObjectCopyWith<$R, double, double>>
  get newOrderTimers => MapCopyWith(
    $value.newOrderTimers,
    (v, t) => ObjectCopyWith(v, $identity, t),
    (v) => call(newOrderTimers: v),
  );
  @override
  MapCopyWith<
    $R,
    int,
    OrderCakeConfig,
    OrderCakeConfigCopyWith<$R, OrderCakeConfig, OrderCakeConfig>
  >
  get orderCakeConfigs => MapCopyWith(
    $value.orderCakeConfigs,
    (v, t) => v.copyWith.$chain(t),
    (v) => call(orderCakeConfigs: v),
  );
  @override
  ListCopyWith<$R, CakeOrder, CakeOrderCopyWith<$R, CakeOrder, CakeOrder>>
  get orders => ListCopyWith(
    $value.orders,
    (v, t) => v.copyWith.$chain(t),
    (v) => call(orders: v),
  );
  @override
  RandomConfigCopyWith<$R, RandomConfig, RandomConfig> get randomConfig =>
      $value.randomConfig.copyWith.$chain((v) => call(randomConfig: v));
  @override
  ListCopyWith<$R, Upgrade, ObjectCopyWith<$R, Upgrade, Upgrade>>
  get upgrades => ListCopyWith(
    $value.upgrades,
    (v, t) => ObjectCopyWith(v, $identity, t),
    (v) => call(upgrades: v),
  );
  @override
  $R call({
    List<Item>? items,
    int? customerSatisfaction,
    bool? isFirstOrder,
    Map<int, double>? newOrderTimers,
    Map<int, OrderCakeConfig>? orderCakeConfigs,
    List<CakeOrder>? orders,
    RandomConfig? randomConfig,
    OvenState? ovenState,
    List<Upgrade>? upgrades,
  }) => $apply(
    FieldCopyWithData({
      if (items != null) #items: items,
      if (customerSatisfaction != null)
        #customerSatisfaction: customerSatisfaction,
      if (isFirstOrder != null) #isFirstOrder: isFirstOrder,
      if (newOrderTimers != null) #newOrderTimers: newOrderTimers,
      if (orderCakeConfigs != null) #orderCakeConfigs: orderCakeConfigs,
      if (orders != null) #orders: orders,
      if (randomConfig != null) #randomConfig: randomConfig,
      if (ovenState != null) #ovenState: ovenState,
      if (upgrades != null) #upgrades: upgrades,
    }),
  );
  @override
  Save $make(CopyWithData data) => Save(
    items: data.get(#items, or: $value.items),
    customerSatisfaction: data.get(
      #customerSatisfaction,
      or: $value.customerSatisfaction,
    ),
    isFirstOrder: data.get(#isFirstOrder, or: $value.isFirstOrder),
    newOrderTimers: data.get(#newOrderTimers, or: $value.newOrderTimers),
    orderCakeConfigs: data.get(#orderCakeConfigs, or: $value.orderCakeConfigs),
    orders: data.get(#orders, or: $value.orders),
    randomConfig: data.get(#randomConfig, or: $value.randomConfig),
    ovenState: data.get(#ovenState, or: $value.ovenState),
    upgrades: data.get(#upgrades, or: $value.upgrades),
  );

  @override
  SaveCopyWith<$R2, Save, $Out2> $chain<$R2, $Out2>(Then<$Out2, $R2> t) =>
      _SaveCopyWithImpl<$R2, $Out2>($value, $cast, t);
}

