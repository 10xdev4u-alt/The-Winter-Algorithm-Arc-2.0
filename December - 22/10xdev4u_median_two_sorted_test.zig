const std = @import("std");
const solution = @import("10xdev4u_median_two_sorted.zig");

test "day 22 sample 1" {
    const got = try solution.solve(std.testing.allocator, "2 1\n1 3\n2\n");
    defer std.testing.allocator.free(got);
    try std.testing.expectEqualStrings("2.00000\n", got);
}

test "day 22 sample 2" {
    const got = try solution.solve(std.testing.allocator, "2 2\n1 2\n3 4\n");
    defer std.testing.allocator.free(got);
    try std.testing.expectEqualStrings("2.50000\n", got);
}
