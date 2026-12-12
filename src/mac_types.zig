const std = @import("std");

pub const OSStatus = enum(i32) {
    no_err = 0,
    _,
};

pub const FourCharCode = u32;
pub const OSType = FourCharCode;

pub fn fourCharCode(code: *const [4]u8) FourCharCode {
    return std.mem.readInt(FourCharCode, code, .big);
}

pub const Boolean = u8;
