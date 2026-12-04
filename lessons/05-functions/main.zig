const std = @import("std");
const examples = @import("examples.zig");

pub fn main() void {
    // 01. Basic Function Call
    const sum = examples.add(10, 20);
    std.debug.print("Addition: {d}\n", .{sum});

    // 02. Function With Multiple Parameters
    const difference = examples.subtract(30, 10);
    std.debug.print("Subtraction: {d}\n", .{difference});

    // 03. Function With Boolean Return
    const even = examples.isEven(42);
    std.debug.print("Is even: {}\n", .{even});

    // 04. Function With Floating-point Return
    const area = examples.rectangleArea(10.0, 5.0);
    std.debug.print("Rectangle area: {d}\n", .{area});

    // 05. Function With String Parameter
    examples.greet("Akylos");

    // 06. Function With Early Return
    const sign = examples.classify(-10);
    std.debug.print("Number sign: {d}\n", .{sign});
}
