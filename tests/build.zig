const std = @import("std");
const Translator = @import("translate_c").Translator;

pub fn build(b: *std.Build) void {
    const optimize = b.standardOptimizeOption(.{});
    const header = b.addWriteFiles().add("au.h", "#include <AudioToolbox/AudioToolbox.h>\n");

    const test_step = b.step("test", "Check the Audio Unit ABI for every supported target");
    for (targets) |query| {
        const target = b.resolveTargetQuery(query);
        const translator: Translator = .init(b, b.dependency("translate_c", .{}), .{
            .name = "au",
            .c_source_file = header,
            .target = target,
            .optimize = optimize,
            .char_signedness = null,
        });
        const tests = b.addTest(.{
            .root_module = b.createModule(.{
                .root_source_file = b.path("src/root.zig"),
                .target = target,
                .optimize = optimize,
                .imports = &.{
                    .{ .name = "au_zig", .module = b.dependency("au_zig", .{}).module("au_zig") },
                    .{ .name = "au_c", .module = translator.mod },
                },
            }),
        });
        test_step.dependOn(&tests.step);
    }
}

const targets = [_]std.Target.Query{
    .{ .cpu_arch = .x86_64 },
    .{ .cpu_arch = .aarch64 },
};
