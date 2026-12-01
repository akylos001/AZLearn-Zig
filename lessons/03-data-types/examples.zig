const std = @import("std");

pub fn main() void {
    // Integer
    const age: u32 = 26;
    const temperature: i32 = -10;

    // Floating-point
    const pi: f64 = 3.141592653589793;

    // Boolean
    const is_learning: bool = true;

    // String
    const language: []const u8 = "Zig";

    // Array
    const numbers: [5]i32 = .{ 10, 20, 30, 40, 50 };

    std.debug.print("Age: {d}\n", .{age});
    std.debug.print("Temperature: {d}\n", .{temperature});
    std.debug.print("Pi: {d}\n", .{pi});
    std.debug.print("Learning: {}\n", .{is_learning});
    std.debug.print("Language: {s}\n", .{language});
    std.debug.print("Array length: {d}\n", .{numbers.len});
    std.debug.print("Array first element: {d}\n", .{numbers[0]});
}
