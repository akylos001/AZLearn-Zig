const std = @import("std");
const testing = std.testing;

// Exercise 01: Multiplication
fn multiply(a: i32, b: i32) i32 {
    // TODO: Return the product of a and b.
    return 0;
}

// Exercise 02: Absolute Value
fn absolute(value: i32) i32 {
    // TODO: Return the absolute value.
    return 0;
}

// Exercise 03: Clamp
fn clamp(value: i32, min: i32, max: i32) i32 {
    // TODO: Restrict value to the range [min, max].
    return 0;
}

// Exercise 04: Odd Number Detection
fn isOdd(value: i32) bool {
    // TODO: Return true if value is odd.
    return false;
}

// Test 01: Multiplication
test "multiply" {
    try testing.expectEqual(@as(i32, 42), multiply(6, 7));
    try testing.expectEqual(@as(i32, -20), multiply(4, -5));
}

// Test 02: Absolute Value
test "absolute" {
    try testing.expectEqual(@as(i32, 10), absolute(-10));
    try testing.expectEqual(@as(i32, 10), absolute(10));
    try testing.expectEqual(@as(i32, 0), absolute(0));
}

// Test 03: Clamp
test "clamp" {
    try testing.expectEqual(@as(i32, 10), clamp(15, 0, 10));
    try testing.expectEqual(@as(i32, 0), clamp(-5, 0, 10));
    try testing.expectEqual(@as(i32, 7), clamp(7, 0, 10));
}

// Test 04: Odd Number Detection
test "isOdd" {
    try testing.expect(isOdd(3));
    try testing.expect(isOdd(-3));
    try testing.expect(!isOdd(4));
    try testing.expect(!isOdd(0));
}
