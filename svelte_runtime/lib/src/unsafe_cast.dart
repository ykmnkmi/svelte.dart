// JS interop casts only.
@pragma('dart2js:as:trust')
@pragma('dart2js:tryInline')
@pragma('wasm:prefer-inline')
T unsafeCast<T>(Object? value) {
  return value as T;
}
