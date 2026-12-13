const std = @import("std");

pub fn assertCompatible(comptime CType: type, comptime ZigType: type) void {
    if (@typeInfo(CType) == .optional) return assertCompatible(@typeInfo(CType).optional.child, ZigType);

    switch (@typeInfo(ZigType)) {
        .@"enum" => |zig| {
            if (zig.mode != .nonexhaustive) incompatible(CType, ZigType);
            assertCompatible(CType, zig.tag_type);
        },
        .int => |zig| switch (@typeInfo(CType)) {
            .int => |c| if (c.signedness != zig.signedness or c.bits != zig.bits) incompatible(CType, ZigType),
            else => incompatible(CType, ZigType),
        },
        .pointer => |zig| switch (@typeInfo(CType)) {
            .pointer => |c| {
                if (c.attrs.@"const" != zig.attrs.@"const") incompatible(CType, ZigType);
                assertCompatible(c.child, zig.child);
            },
            else => incompatible(CType, ZigType),
        },
        .@"opaque" => {
            if (@typeInfo(CType) != .@"opaque") incompatible(CType, ZigType);
            if ((CType == anyopaque) != (ZigType == anyopaque)) incompatible(CType, ZigType);
        },
        else => incompatible(CType, ZigType),
    }
}

fn incompatible(comptime CType: type, comptime ZigType: type) noreturn {
    @compileError("incompatible ABI: " ++ @typeName(CType) ++ " and " ++ @typeName(ZigType));
}

pub fn assertEnum(comptime CInt: type, comptime ZigEnum: type, comptime values: anytype) void {
    assertCompatible(CInt, ZigEnum);

    for (std.meta.fieldNames(@TypeOf(values))) |name| {
        const expected = @field(values, name);
        const actual = @backingInt(@field(ZigEnum, name));
        if (expected != actual) {
            @compileError(std.fmt.comptimePrint("{s}: expected {any}, found {any}", .{ name, expected, actual }));
        }
    }

    for (std.meta.fieldNames(ZigEnum) ++ std.meta.declarations(ZigEnum)) |name| {
        if (!@hasField(@TypeOf(values), name)) @compileError("not compared: " ++ name);
    }
}

pub fn assertEqual(comptime expected: anytype, comptime actual: anytype) void {
    if (expected != actual) {
        @compileError(std.fmt.comptimePrint("expected {any}, found {any}", .{ expected, actual }));
    }
}
