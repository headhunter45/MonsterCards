#!/usr/bin/env bash
#
# scripts/project-config.sh
#
# Development commands for MonsterCards (Android and iOS). Loaded by scripts/env.sh, which also
# provides _use_node, _run_logged, _run_until_failure and _run_every.
# The comment line right above a function is its project-help text.

# --- Toolchain helpers ---

# The Android build needs JDK 21. On macOS, pick it if JAVA_HOME is something else.
_use_java_21() {
    if [ -x /usr/libexec/java_home ]; then
        JAVA_HOME="$(/usr/libexec/java_home -v 21 -F 2>/dev/null)" || {
            echo "JDK 21 is required for the Android build." >&2
            return 1
        }
        export JAVA_HOME
    fi
}

_gradle() {
    ( _use_java_21 && cd "$REPO_ROOT/Android" && ./gradlew "$@" )
}

# Set IOS_SIMULATOR_ID in scripts/env.local.sh to choose a simulator.
_ios_simulator_id() {
    if [ -n "${IOS_SIMULATOR_ID:-}" ]; then
        echo "$IOS_SIMULATOR_ID"
        return
    fi
    # The first iPhone of the newest installed iOS; older ones can be below the
    # app's deployment target.
    xcrun simctl list devices available |
        awk '/^-- /{ first = 1 } /iPhone/ && first { line = $0; first = 0 } END { print line }' |
        sed -nE 's/.*\(([-0-9A-F]{36})\).*/\1/p'
}

_xcodebuild() {
    ( cd "$REPO_ROOT/iOS" && xcodebuild "$@" \
        -project MonsterCards.xcodeproj -scheme MonsterCards \
        -derivedDataPath build \
        CODE_SIGNING_ALLOWED=NO CODE_SIGNING_REQUIRED=NO )
}

_ios_test() {
    local id
    id="$(_ios_simulator_id)"
    [ -n "$id" ] || { echo "No iPhone simulator is available." >&2; return 1; }
    _xcodebuild test -destination "platform=iOS Simulator,id=$id" "$@"
}

# --- Android ---

# Build the Android debug APK
build-android() {
    _gradle assembleDebug -PversionName="$(project-version)" "$@"
}

# Run Android JVM unit tests; pass a test name to filter
test-android() {
    if [ $# -eq 0 ]; then
        _gradle testDebugUnitTest
    elif [[ "$1" == -* ]]; then
        _gradle testDebugUnitTest "$@"
    else
        _gradle testDebugUnitTest --tests "$*"
    fi
}

# Run Android instrumented tests (needs a device or emulator)
test-android-device() {
    _gradle connectedDebugAndroidTest "$@"
}

# Run Android lint
lint-android() {
    _gradle lintDebug "$@"
}

# Install the debug APK on the connected device or emulator
install-android() {
    _gradle installDebug "$@"
}

# Remove Android build output
clean-android() {
    _gradle clean
}

# --- iOS (macOS with Xcode only) ---

# Build the iOS app for the simulator
build-ios() {
    _xcodebuild build -configuration Debug -destination 'generic/platform=iOS Simulator' \
        MARKETING_VERSION="$(project-version)" "$@"
}

# Run the iOS unit tests
test-ios() {
    _ios_test -only-testing:MonsterCardsTests "$@"
}

# Run the iOS UI tests (slow)
test-ios-ui() {
    _ios_test -only-testing:MonsterCardsUITests "$@"
}

# Remove iOS build output
clean-ios() {
    rm -rf "$REPO_ROOT/iOS/build"
}

# --- Everything ---

# Build both apps, stopping at the first failure
build-all() {
    _run_until_failure build-all build-android build-ios
}

# Run the Android and iOS unit tests
test-all() {
    _run_every test-all test-android test-ios
}

# Run all linters
lint-all() {
    _run_every lint-all lint-android
}

# Remove all build output
clean-all() {
    _run_every clean-all clean-android clean-ios
}
