const std = @import("std");

pub fn main() void {
    // 常量声明
    const name: []const u8 = "Akylos";
    const age: u32 = 25;

    // 可变变量声明
    var year: u32 = 2026;
    year = 2027;

    std.debug.print("Name: {s}\n", .{name});
    std.debug.print("Age: {d}\n", .{age});
    std.debug.print("Year: {d}\n", .{year});
}
