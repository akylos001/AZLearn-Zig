const std = @import("std");

// 01. Basic Function
pub fn add(a: i32, b: i32) i32 {
    return a + b;
}

// 02. Function With Multiple Parameters
pub fn subtract(a: i32, b: i32) i32 {
    return a - b;
}

// 03. Function With Boolean Return
pub fn isEven(value: i32) bool {
    return value % 2 == 0;
}

// 04. Function With Floating-point Return
pub fn rectangleArea(length: f64, width: f64) f64 {
    return multiply(length, width);
}

// Private Helper Function
fn multiply(a: f64, b: f64) f64 {
    return a * b;
}

// 05. Function With String Parameter
pub fn greet(name: []const u8) void {
    std.debug.print("Hello, {s}!\n", .{name});
}

// 06. Function With Early Return
pub fn classify(value: i32) i8 {
    if (value > 0) return 1;
    if (value < 0) return -1;

    return 0;
}

// 07. Function With Conditional Return
pub fn max(a: i32, b: i32) i32 {
    if (a > b) {
        return a;
    }

    return b;
}

// 08. Function Without Parameters
pub fn getAnswer() i32 {
    return 42;
}
