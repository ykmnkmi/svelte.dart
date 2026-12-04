import 'package:meta/meta_meta.dart';

export 'package:svelte/src/dsl.dart';
export 'package:svelte/src/lifecycle.dart';
export 'package:svelte_runtime/component.dart' show Component;
export 'package:svelte_runtime/render.dart' show mount, hydrate;
export 'package:svelte_runtime/runes.dart'
    show
        Bindable,
        Derived,
        Prop,
        State,
        derived,
        effect,
        effectPre,
        effectRoot,
        effectTracking,
        lateState,
        state;

@Target({TargetKind.classType, TargetKind.function})
final class Svelte {
  const Svelte();
}
