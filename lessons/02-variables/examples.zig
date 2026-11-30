const std = @import("std");

pub fn main() void {
    const number: i32 = -10;
    const positive: u32 = 100;
    const letter: u8 = 'A';

    var score: u32 = 10;
    score = 20;

    std.debug.print("number: {d}\n", .{number});
    std.debug.print("positive: {d}\n", .{positive});
    std.debug.print("letter: {c}\n", .{letter});
    std.debug.print("score: {d}\n", .{score});
}
