const std = @import("std");
const solution = @import("10xdev4u_max_path_sum_tree.zig");

test "day 30 sample 1" {
    const got = try solution.solve(std.testing.allocator, "7\n-10 9 20 -1 -1 15 7\n");
    defer std.testing.allocator.free(got);
    try std.testing.expectEqualStrings("42\n", got);
}

test "day 30 sample 2" {
    const got = try solution.solve(std.testing.allocator, "5\n-5 -2 -8 -1 -3\n");
    defer std.testing.allocator.free(got);
    try std.testing.expectEqualStrings("-2\n", got);
}
