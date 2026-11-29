const std = @import("std");

pub fn main() void {
    std.debug.print("Hello, Zig!\n", .{});
    std.debug.print("Learning Zig!\n", .{});
    std.debug.print("AZLearn-Zig\n", .{});
}

// 后续可以逐渐增加：
// - 不同输出方式
// - 多行输出
// - 字符串和转义字符
// - 不同代码结构
// - 编译错误实验
// - 标准库功能探索
// 注意：这里的 main 只是为了独立运行实验。以后我们会学习如何组织模块，避免每个文件都依赖独立入口。
