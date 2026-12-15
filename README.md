# au-zig

Zig bindings for the [Audio Unit v2](https://developer.apple.com/documentation/audiotoolbox/audio-unit-v2-c-api) audio plugin API.

Based on macOS SDK 26.5.

Not included:

- Audio Unit v3 and other Objective-C APIs
- `AUGraph.h`, `AUMIDIController.h`, `AudioCodec.h`, `AudioUnitCarbonView.h`
- APIs unavailable on macOS
- CoreFoundation, CoreMIDI, and other system APIs, except for types used by the Audio Unit headers

## Setup

Add au-zig as a dependency:

For Zig 0.18.0-dev:

```bash
zig fetch --save git+https://github.com/szkkng/au-zig
```

For Zig 0.17.x:

```bash
zig fetch --save git+https://github.com/szkkng/au-zig#zig-0.17.x
```

Import the `au_zig` module in your `build.zig` and link AudioToolbox:

```zig
const au = b.dependency("au_zig", .{});
your_module.addImport("au", au.module("au_zig"));
your_module.linkFramework("AudioToolbox", .{});
```

## License

MIT.
