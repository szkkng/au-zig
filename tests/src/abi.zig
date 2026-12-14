const std = @import("std");

pub fn assertCompatible(comptime CType: type, comptime ZigType: type) void {
    if (@typeInfo(CType) == .optional) return assertCompatible(@typeInfo(CType).optional.child, ZigType);

    switch (@typeInfo(ZigType)) {
        .@"enum" => |zig| {
            if (zig.mode != .nonexhaustive) incompatible(CType, ZigType);
            assertCompatible(CType, zig.tag_type);
        },
        .int => |zig| switch (@typeInfo(CType)) {
            .int => |c| if (CType == c_char) {
                if (ZigType != u8) incompatible(CType, ZigType);
            } else if (c.signedness != zig.signedness or c.bits != zig.bits) incompatible(CType, ZigType),
            else => incompatible(CType, ZigType),
        },
        .float => |zig| switch (@typeInfo(CType)) {
            .float => |c| if (c.bits != zig.bits) incompatible(CType, ZigType),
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
        .optional => |zig| {
            if (@typeInfo(zig.child) != .pointer) incompatible(CType, ZigType);
            assertCompatible(CType, zig.child);
        },
        .array => |zig| switch (@typeInfo(CType)) {
            .array => |c| {
                if (c.len != zig.len) incompatible(CType, ZigType);
                assertCompatible(c.child, zig.child);
            },
            else => incompatible(CType, ZigType),
        },
        .@"struct" => |zig| switch (@typeInfo(CType)) {
            .@"struct" => {
                if (zig.layout != .@"extern") incompatible(CType, ZigType);
                if (@sizeOf(CType) != @sizeOf(ZigType) or @alignOf(CType) != @alignOf(ZigType)) incompatible(CType, ZigType);

                const c_names = std.meta.fieldNames(CType);
                const zig_names = std.meta.fieldNames(ZigType);
                if (c_names.len != zig_names.len) incompatible(CType, ZigType);

                for (c_names, zig_names) |c_name, zig_name| {
                    if (@offsetOf(CType, c_name) != @offsetOf(ZigType, zig_name)) incompatible(CType, ZigType);
                    assertCompatible(@FieldType(CType, c_name), @FieldType(ZigType, zig_name));
                }
            },
            .int => assertCompatible(CType, zig.backing_integer orelse incompatible(CType, ZigType)),
            else => incompatible(CType, ZigType),
        },
        .@"union" => |zig| switch (@typeInfo(CType)) {
            .@"union" => {
                if (zig.layout != .@"extern") incompatible(CType, ZigType);
                if (@sizeOf(CType) != @sizeOf(ZigType) or @alignOf(CType) != @alignOf(ZigType)) incompatible(CType, ZigType);

                const c_names = std.meta.fieldNames(CType);
                const zig_names = std.meta.fieldNames(ZigType);
                if (c_names.len != zig_names.len) incompatible(CType, ZigType);

                for (c_names, zig_names) |c_name, zig_name| {
                    assertCompatible(@FieldType(CType, c_name), @FieldType(ZigType, zig_name));
                }
            },
            else => incompatible(CType, ZigType),
        },
        .@"fn" => |zig| switch (@typeInfo(CType)) {
            .@"fn" => |c| {
                if (!std.meta.eql(c.attrs, zig.attrs)) incompatible(CType, ZigType);
                if (c.param_types.len != zig.param_types.len) incompatible(CType, ZigType);

                for (c.param_types, zig.param_types) |c_param, zig_param| {
                    assertCompatible(c_param.?, zig_param.?);
                }
                assertCompatible(c.return_type.?, zig.return_type.?);
            },
            else => incompatible(CType, ZigType),
        },
        .void => if (CType != void) incompatible(CType, ZigType),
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
