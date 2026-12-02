const std = @import("std");

pub fn main() void {
    // ==========================================
    // 01. if / else
    // ==========================================

    const age: u8 = 20;

    if (age >= 18) {
        std.debug.print("Adult\n", .{});
    } else {
        std.debug.print("Minor\n", .{});
    }

    // ==========================================
    // 02. switch
    // ==========================================

    const day: u8 = 3;

    switch (day) {
        1 => std.debug.print("Monday\n", .{}),
        2 => std.debug.print("Tuesday\n", .{}),
        3 => std.debug.print("Wednesday\n", .{}),
        else => std.debug.print("Other day\n", .{}),
    }

    // ==========================================
    // 03. while
    // ==========================================

    var count: u8 = 0;

    while (count < 5) {
        std.debug.print("{d}\n", .{count});
        count += 1;
    }

    // ==========================================
    // 04. for
    // ==========================================

    const numbers = [_]i32{ 10, 20, 30, 40 };

    for (numbers) |number| {
        std.debug.print("{d}\n", .{number});
    }
}
