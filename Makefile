# Makes building easier: just type 'make android' or 'make ios'

.PHONY: init gen build-android build-ios clean

# Initial setup
init:
	flutter pub get
	cd rust && cargo build
	$(MAKE) gen

# Generate bridge code
gen:
	cd rust && flutter_rust_bridge_codegen generate

# Build for Android
build-android:
	cd rust && cargo ndk \
		-t arm64-v8a \
		-t armeabi-v7a \
		-t x86_64 \
		-o ../android/app/src/main/jniLibs \
		build --release
	flutter build apk --release

# Build for iOS
build-ios:
	cd rust && cargo lipo --release
	cp rust/target/universal/release/librust.a ios/
	flutter build ios --release

# Clean all build artifacts
clean:
	flutter clean
	cd rust && cargo clean
	rm -rf android/app/src/main/jniLibs
	rm -f ios/librust.a