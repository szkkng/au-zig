const std = @import("std");

pub fn assertCompatible(comptime CType: type, comptime ZigType: type) void {
    comptime {
        @setEvalBranchQuota(100_000);
        compare(CType, ZigType, &.{});
    }
}

const TypePair = struct { c: type, zig: type };

fn compare(comptime CType: type, comptime ZigType: type, comptime parents: []const TypePair) void {
    const c = @typeInfo(CType);
    const zig = @typeInfo(ZigType);
    if (c == .optional) return compare(c.optional.child, ZigType, parents);
    switch (zig) {
        .@"enum" => |e| {
            if (e.mode != .nonexhaustive) incompatible(CType, ZigType);
            return compare(CType, e.tag_type, parents);
        },
        .@"struct" => |s| if (s.backing_integer) |Int| return compare(CType, Int, parents),
        .optional => |o| {
            if (@typeInfo(o.child) != .pointer) incompatible(CType, ZigType);
            return compare(CType, o.child, parents);
        },
        else => {},
    }
    if (std.meta.activeTag(c) != std.meta.activeTag(zig)) incompatible(CType, ZigType);
    if (c != .@"fn" and c != .@"opaque") {
        if (@sizeOf(CType) != @sizeOf(ZigType) or @alignOf(CType) != @alignOf(ZigType)) incompatible(CType, ZigType);
    }

    for (parents) |pair| {
        if (pair.c == CType and pair.zig == ZigType) return;
    }

    const path = parents ++ [_]TypePair{.{ .c = CType, .zig = ZigType }};
    switch (c) {
        .pointer => |c_ptr| {
            const zig_ptr = zig.pointer;
            if (c_ptr.attrs.@"const" != zig_ptr.attrs.@"const") incompatible(CType, ZigType);
            compare(c_ptr.child, zig_ptr.child, path);
        },
        .@"fn" => |c_fn| {
            const zig_fn = zig.@"fn";
            if (!std.meta.eql(c_fn.attrs, zig_fn.attrs)) incompatible(CType, ZigType);
            if (c_fn.param_types.len != zig_fn.param_types.len) incompatible(CType, ZigType);

            for (c_fn.param_types, zig_fn.param_types) |c_param, zig_param| {
                compare(c_param.?, zig_param.?, path);
            }
            compare(c_fn.return_type.?, zig_fn.return_type.?, path);
        },
        .@"struct", .@"union" => {
            if (std.meta.containerLayout(ZigType) != .@"extern") incompatible(CType, ZigType);

            const c_names = std.meta.fieldNames(CType);
            const zig_names = std.meta.fieldNames(ZigType);
            if (c_names.len != zig_names.len) incompatible(CType, ZigType);

            for (c_names, zig_names) |c_name, zig_name| {
                if (c == .@"struct" and @offsetOf(CType, c_name) != @offsetOf(ZigType, zig_name)) incompatible(CType, ZigType);
                compare(@FieldType(CType, c_name), @FieldType(ZigType, zig_name), path);
            }
        },
        .array => |array| {
            if (array.len != zig.array.len) incompatible(CType, ZigType);
            compare(array.child, zig.array.child, path);
        },
        .int => |int| if (CType == c_char) {
            if (ZigType != u8) incompatible(CType, ZigType);
        } else if (!std.meta.eql(int, zig.int)) incompatible(CType, ZigType),
        .float => |float| if (float.bits != zig.float.bits) incompatible(CType, ZigType),
        .@"opaque" => if ((CType == anyopaque) != (ZigType == anyopaque)) incompatible(CType, ZigType),
        .void => {},
        else => incompatible(CType, ZigType),
    }
}

fn incompatible(comptime CType: type, comptime ZigType: type) noreturn {
    @compileError("incompatible ABI: " ++ @typeName(CType) ++ " and " ++ @typeName(ZigType));
}

pub fn assertEnum(comptime CInt: type, comptime ZigEnum: type, comptime values: anytype) void {
    @setEvalBranchQuota(100_000);
    assertCompatible(CInt, ZigEnum);

    for (std.meta.fieldNames(@TypeOf(values))) |name| {
        const expected = @field(values, name);
        const actual = @backingInt(@field(ZigEnum, name));
        if (expected != actual) {
            @compileError(std.fmt.comptimePrint("{s}: expected {any}, found {any}", .{ name, expected, actual }));
        }
    }

    for (std.meta.fieldNames(ZigEnum) ++ std.meta.declarations(ZigEnum)) |name| {
        if (@TypeOf(@field(ZigEnum, name)) != ZigEnum) continue;
        if (!@hasField(@TypeOf(values), name)) @compileError("not compared: " ++ name);
    }
}

pub fn assertEqualStrings(comptime expected: []const u8, comptime actual: []const u8) void {
    @setEvalBranchQuota(100_000);
    if (!std.mem.eql(u8, expected, actual)) {
        @compileError(std.fmt.comptimePrint("expected \"{s}\", found \"{s}\"", .{ expected, actual }));
    }
}

pub fn assertEqual(comptime expected: anytype, comptime actual: anytype) void {
    if (expected != actual) {
        @compileError(std.fmt.comptimePrint("expected {any}, found {any}", .{ expected, actual }));
    }
}
