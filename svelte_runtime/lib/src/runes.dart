import 'package:meta/meta.dart';
import 'package:svelte_runtime/src/reactivity.dart' as reactivity;

@optionalTypeArgs
abstract interface class Prop<T> {
  const factory Prop(T Function() getter) = reactivity.Prop<T>;

  const factory Prop.value(T value) = reactivity.DefaultProp<T>;

  T call();
}

@optionalTypeArgs
abstract interface class Bindable<T> implements Prop<T> {
  const factory Bindable(T Function() getter, void Function(T value) setter) =
      reactivity.BindableProp<T>;

  const factory Bindable.value(T value) = reactivity.DefaultProp<T>;

  void set(T value);
}

@optionalTypeArgs
abstract interface class State<T> implements Bindable<T> {
  void update(void Function(T value) callback);
}

State<T> state<T>(T value) {
  return reactivity.createState<T>(value);
}

State<T> lateState<T>() {
  return reactivity.createLateState<T>();
}

@optionalTypeArgs
abstract interface class Derived<T> implements Prop<T> {}

Derived<T> derived<T>(T Function() callback) {
  return reactivity.createDerived<T>(callback);
}

bool get effectTracking {
  return reactivity.effectTracking();
}

void effect<T>(T Function() callback) {
  reactivity.createUserEffect<T>(callback);
}

void effectPre<T>(T Function() callback) {
  reactivity.createUserEffectPre<T>(callback);
}

void Function() effectRoot<T>(T Function() callback) {
  return reactivity.effectRoot<T>(callback);
}
