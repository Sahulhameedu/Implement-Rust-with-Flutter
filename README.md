## **Flutter Project with Implementation of rust programming**
By using this approach we can get system level features and information.

**Step to follow to integrate rust bridge**

- Install flutter rust bridge
`cargo install flutter_rust_bridge_codegen`

- Add to existing project
`flutter_rust_bridge_codegen integrate`

- To enable 16kb support add this argument in cargokit > android_environment.dart > _libGccWorkaround 
before returning this function

```

// CRITICAL FIX: Add 16KB page size alignment for Android 15+
// This ensures native libraries are compatible with devices using 16KB pages
rustFlags = '$rustFlags\x1f-C\x1flink-arg=-Wl,-z,max-page-size=16384';

```

- If it is not working add below code at rust > .cargo > cargo.toml
```
[build]
rustflags = ["-C", "link-arg=-Wl,-z,max-page-size=16384"]

[target.aarch64-linux-android]
rustflags = ["-C", "link-arg=-Wl,-z,max-page-size=16384"]

[target.armv7-linux-androideabi]
rustflags = ["-C", "link-arg=-Wl,-z,max-page-size=16384"]

[target.x86_64-linux-android]
rustflags = ["-C", "link-arg=-Wl,-z,max-page-size=16384"]

[target.i686-linux-android]
rustflags = ["-C", "link-arg=-Wl,-z,max-page-size=16384"]
```
File: rust_builder/cargokit/build_tool/lib/src/android_environment.dart

Use this command to generate the bridge code:

`flutter_rust_bridge_codegen generate`
or

Use this command to watch for changes and auto generate the bridge code:
`flutter_rust_bridge_codegen generate --watch`