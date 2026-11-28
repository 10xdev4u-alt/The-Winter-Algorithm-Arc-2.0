const std = @import("std");
const solution = @import("10xdev4u_smallest_subarray.zig");

test "day 09 sample 1" {
    const got = try solution.solve(std.testing.allocator, "6 51\n1 4 45 6 0 19\n");
    defer std.testing.allocator.free(got);
    try std.testing.expectEqualStrings("3\n", got);
}

test "day 09 sample 2" {
    const got = try solution.solve(std.testing.allocator, "5 100\n1 10 5 2 7\n");
    defer std.testing.allocator.free(got);
    try std.testing.expectEqualStrings("0\n", got);
}
