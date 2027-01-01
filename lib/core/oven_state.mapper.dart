// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
// ignore_for_file: type=lint
// ignore_for_file: invalid_use_of_protected_member
// ignore_for_file: unused_element, unnecessary_cast, override_on_non_overriding_member
// ignore_for_file: strict_raw_type, inference_failure_on_untyped_parameter

part of 'oven_state.dart';

class OvenStateMapper extends ClassMapperBase<OvenState> {
  OvenStateMapper._();

  static OvenStateMapper? _instance;
  static OvenStateMapper ensureInitialized() {
    if (_instance == null) {
      MapperContainer.globals.use(_instance = OvenStateMapper._());
    }
    return _instance!;
  }

  @override
  final String id = 'OvenState';

  static int _$selectedCake(OvenState v) => v.selectedCake;
  static const Field<OvenState, int> _f$selectedCake = Field(
    'selectedCake',
    _$selectedCake,
  );
  static int? _$currentlyBakingCake(OvenState v) => v.currentlyBakingCake;
  static const Field<OvenState, int> _f$currentlyBakingCake = Field(
    'currentlyBakingCake',
    _$currentlyBakingCake,
    opt: true,
  );
  static double _$ovenProgress(OvenState v) => v.ovenProgress;
  static const Field<OvenState, double> _f$ovenProgress = Field(
    'ovenProgress',
    _$ovenProgress,
  );

  @override
  final MappableFields<OvenState> fields = const {
    #selectedCake: _f$selectedCake,
    #currentlyBakingCake: _f$currentlyBakingCake,
    #ovenProgress: _f$ovenProgress,
  };

  static OvenState _instantiate(DecodingData data) {
    return OvenState(
      selectedCake: data.dec(_f$selectedCake),
      currentlyBakingCake: data.dec(_f$currentlyBakingCake),
      ovenProgress: data.dec(_f$ovenProgress),
    );
  }

  @override
  final Function instantiate = _instantiate;

  static OvenState fromMap(Map<String, dynamic> map) {
    return ensureInitialized().decodeMap<OvenState>(map);
  }

  static OvenState fromJson(String json) {
    return ensureInitialized().decodeJson<OvenState>(json);
  }
}

mixin OvenStateMappable {
  String toJson() {
    return OvenStateMapper.ensureInitialized().encodeJson<OvenState>(
      this as OvenState,
    );
  }

  Map<String, dynamic> toMap() {
    return OvenStateMapper.ensureInitialized().encodeMap<OvenState>(
      this as OvenState,
    );
  }

  @override
  String toString() {
    return OvenStateMapper.ensureInitialized().stringifyValue(
      this as OvenState,
    );
  }

  @override
  bool operator ==(Object other) {
    return OvenStateMapper.ensureInitialized().equalsValue(
      this as OvenState,
      other,
    );
  }

  @override
  int get hashCode {
    return OvenStateMapper.ensureInitialized().hashValue(this as OvenState);
  }
}

