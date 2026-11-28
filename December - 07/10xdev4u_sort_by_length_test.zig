const std = @import("std");
const solution = @import("10xdev4u_sort_by_length.zig");

test "day 07 sample 1" {
    const got = try solution.solve(std.testing.allocator, "4\nGeeksforGeeks I from am\n");
    defer std.testing.allocator.free(got);
    try std.testing.expectEqualStrings("I am from GeeksforGeeks\n", got);
}

test "day 07 sample 2" {
    const got = try solution.solve(std.testing.allocator, "4\nYou are beautiful looking\n");
    defer std.testing.allocator.free(got);
    try std.testing.expectEqualStrings("You are looking beautiful\n", got);
}
