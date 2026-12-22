# darling-stub-gen

A tool for [Darling](https://github.com/darlinghq/darling) developers that reads a Mach-O library or framework binary and writes stub source code for it: headers, sources and a `CMakeLists.txt` for Darling's build. A stub lets programs that link to a missing library load, without implementing what it does.

Darling also has a script, `tools/darling-stub-gen`, which [Generating stubs](https://docs.darlinghq.org/contributing/generating-stubs.html) describes. It's a separate program that uses class-dump. This repository is an Objective-C tool that reads the binary with [MachO-Kit](https://github.com/darlinghq/MachO-Kit).

## Building

It's an Xcode project, so build it on macOS. The deployment target is macOS 12.3.

```sh
git submodule update --init --recursive
xcodebuild -project darling-stub-gen.xcodeproj -scheme darling-stub-gen
```

## Usage

```sh
darling-stub-gen <binary> [<output directory>]
```

The output directory defaults to `~/Desktop`. The tool creates a directory there, named after the library, with `include`, `src`, `CMakeLists.txt` and a `log` directory that lists symbols by category, including the ones it didn't recognize. It reads single-architecture binaries; extract one from a universal binary with `lipo -thin` first.

Check the generated code before you add it to Darling.

## Testing

The XCTest sources are in `test`. Run them with:

```sh
xcodebuild test -project darling-stub-gen.xcodeproj -scheme darling-stub-gen-test
```

## Contributing

See [Contributing](https://docs.darlinghq.org/contributing/index.html) for how to submit a pull request.
