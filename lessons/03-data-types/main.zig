const std = @import("std");

pub fn main() void {
    // 01. Integer Types（有符号整数）
    const signed_i8: i8 = -100;
    const signed_i16: i16 = -1000;
    const signed_i32: i32 = -100000;
    const signed_i64: i64 = -10000000000;

    std.debug.print("\n=== 01. Integer Types ===\n", .{});
    std.debug.print("i8: {d}\n", .{signed_i8});
    std.debug.print("i16: {d}\n", .{signed_i16});
    std.debug.print("i32: {d}\n", .{signed_i32});
    std.debug.print("i64: {d}\n", .{signed_i64});

    // 02. Unsigned Integer Types（无符号整数）
    const unsigned_u8: u8 = 255;
    const unsigned_u16: u16 = 65535;
    const unsigned_u32: u32 = 100000;
    const unsigned_u64: u64 = 10000000000;

    std.debug.print("\n=== 02. Unsigned Integer Types ===\n", .{});
    std.debug.print("u8: {d}\n", .{unsigned_u8});
    std.debug.print("u16: {d}\n", .{unsigned_u16});
    std.debug.print("u32: {d}\n", .{unsigned_u32});
    std.debug.print("u64: {d}\n", .{unsigned_u64});

    // 03. Platform-sized Integer Types（平台相关整数）
    const size: usize = 100;
    const signed_size: isize = -100;

    std.debug.print("\n=== 03. Platform-sized Integer Types ===\n", .{});
    std.debug.print("usize: {d}\n", .{size});
    std.debug.print("isize: {d}\n", .{signed_size});

    // 04. Floating-point Types（浮点数）
    const float_f32: f32 = 3.14;
    const float_f64: f64 = 3.141592653589793;

    std.debug.print("\n=== 04. Floating-point Types ===\n", .{});
    std.debug.print("f32: {d}\n", .{float_f32});
    std.debug.print("f64: {d}\n", .{float_f64});

    // 05. Boolean Type（布尔类型）
    const is_learning: bool = true;
    const is_finished: bool = false;

    const and_result = is_learning and is_finished;
    const or_result = is_learning or is_finished;
    const not_result = !is_learning;

    std.debug.print("\n=== 05. Boolean Type ===\n", .{});
    std.debug.print("is_learning: {}\n", .{is_learning});
    std.debug.print("is_finished: {}\n", .{is_finished});
    std.debug.print("and: {}\n", .{and_result});
    std.debug.print("or: {}\n", .{or_result});
    std.debug.print("not: {}\n", .{not_result});

    // 06. String（字符串）
    const language: []const u8 = "Zig";
    const greeting: []const u8 = "Hello, Zig!";
    const chinese: []const u8 = "你好，Zig！";

    std.debug.print("\n=== 06. String ===\n", .{});
    std.debug.print("language: {s}\n", .{language});
    std.debug.print("greeting: {s}\n", .{greeting});
    std.debug.print("chinese: {s}\n", .{chinese});
    std.debug.print("language length: {d}\n", .{language.len});
    std.debug.print("chinese byte length: {d}\n", .{chinese.len});

    // 07. Array（数组）
    var numbers: [5]i32 = .{ 10, 20, 30, 40, 50 };

    numbers[1] = 100;

    std.debug.print("\n=== 07. Array ===\n", .{});
    std.debug.print("first element: {d}\n", .{numbers[0]});
    std.debug.print("second element: {d}\n", .{numbers[1]});
    std.debug.print("last element: {d}\n", .{numbers[4]});
    std.debug.print("array length: {d}\n", .{numbers.len});

    // 08. Type Conversion（类型转换）
    const source_integer: i32 = 100;
    const converted_integer: u16 = @intCast(source_integer);

    const source_float: f64 = 3.141592653589793;
    const converted_float: f32 = @floatCast(source_float);

    const integer_to_float: f64 = @floatFromInt(source_integer);
    const float_to_integer: i32 = @intFromFloat(source_float);

    std.debug.print("\n=== 08. Type Conversion ===\n", .{});
    std.debug.print("intCast: {d}\n", .{converted_integer});
    std.debug.print("floatCast: {d}\n", .{converted_float});
    std.debug.print("floatFromInt: {d}\n", .{integer_to_float});
    std.debug.print("intFromFloat: {d}\n", .{float_to_integer});

    // 09. Type Inference（类型推导）
    const inferred_integer = 100;
    const inferred_float = 3.14;
    const inferred_boolean = true;
    const inferred_string = "Zig";

    std.debug.print("\n=== 09. Type Inference ===\n", .{});
    std.debug.print("integer: {d}\n", .{inferred_integer});
    std.debug.print("float: {d}\n", .{inferred_float});
    std.debug.print("boolean: {}\n", .{inferred_boolean});
    std.debug.print("string: {s}\n", .{inferred_string});
}
