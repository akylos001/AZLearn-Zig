const std = @import("std");

pub fn main() void {
    // 练习 1：声明一个 const，保存你的名字。
    const name: []const u8 = "Akylos001";

    // 练习 2：声明一个 const，保存你的年龄，
    // 类型使用 u32。
    const age: u32 = 25;

    // 练习 3：声明一个 var，初始值为 100，
    // 然后将其修改为 200。
    var x: i32 = 100;
    x = 200;

    // 练习 4：声明一个 i32，
    // 保存一个负数。
    var y: i32 = 100;
    y = -200;

    // 练习 5：使用 std.debug.print
    // 输出以上所有变量。
    std.debug.print("Name：{s}\n", .{name});
    std.debug.print("Age：{d}\n", .{age});
    std.debug.print("X：{d}\n", .{x});
    std.debug.print("Y：{d}\n", .{y});
}
