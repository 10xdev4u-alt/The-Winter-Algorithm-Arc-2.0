const std = @import("std");
const solution = @import("10xdev4u_two_sum_min_dist.zig");

test "day 05 sample 1" {
    const got = try solution.solve(std.testing.allocator, "5 9 2\n2 7 11 15 2\n");
    defer std.testing.allocator.free(got);
    try std.testing.expectEqualStrings("1 4\n", got);
}

test "day 05 sample 2" {
    const got = try solution.solve(std.testing.allocator, "4 6 3\n3 2 4 3\n");
    defer std.testing.allocator.free(got);
    try std.testing.expectEqualStrings("0 3\n", got);
}

test "day 05 sample 3" {
    const got = try solution.solve(std.testing.allocator, "3 10 2\n5 5 1\n");
    defer std.testing.allocator.free(got);
    try std.testing.expectEqualStrings("-1 -1\n", got);
}
