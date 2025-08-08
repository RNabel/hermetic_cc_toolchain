# CLAUDE.md - Hermetic CC Toolchain

## Project Overview
This is the hermetic_cc_toolchain project - a C/C++ toolchain that can cross-compile programs using `zig cc`. It packages clang-17, musl, and glibc (2.17-2.38) in a ~40MB package, providing a hermetic build environment for Bazel projects.

## Key Commands

### Testing
```bash
# Run all tests
bazel test //...

# Run specific test suites
bazel test //test/c:all
bazel test //test/cgo:all
bazel test //test/gorace:all
```

### Building
```bash
# Build specific targets
bazel build //test/c:which_libc
bazel build //test/cgo:cgo
```

### Linting and CI
```bash
# Run linting
./ci/lint

# Run release checks
./ci/release
```

### Cross-compilation Examples
```bash
# Build for linux-arm64-musl
bazel build \
    --platforms @zig_sdk//platform:linux_arm64 \
    --extra_toolchains @zig_sdk//toolchain:linux_arm64_musl \
    //test/go:go

# Build with specific glibc version
bazel run --platforms @zig_sdk//libc_aware/platform:linux_amd64_gnu.2.28 //test/c:which_libc
```

## Project Structure
- `toolchain/` - Core toolchain definitions and Zig wrapper
- `test/` - Test suites for C, CGo, and Go race detection
- `examples/` - Example projects showing usage
- `ci/` - CI scripts for linting, testing, and releases
- `rules/` - Bazel rule definitions

## Development Notes
- The project uses Zig as the underlying compiler driver
- Supports multiple platforms: linux (amd64/arm64), darwin (amd64/arm64), windows (amd64)
- Provides both libc-unaware and libc-aware toolchains
- UBSAN is enabled by default in zig cc

## Important Configuration
Add to `.bazelrc`:
```
common --enable_platform_specific_config
build:linux --sandbox_add_mount_pair=/tmp
build:macos --sandbox_add_mount_pair=/var/tmp
build:windows --sandbox_add_mount_pair=C:\Temp
```

## Current Version
v4.0.1 (as of last README update)

## Recent Changes
- Added support for user-provided macOS sysroots via `darwin_sysroot` parameter
- Updated toolchain configuration to handle Darwin SDK paths
- Added MODULE.bazel support for darwin_sysroot configuration
- Created example project demonstrating macOS sysroot usage