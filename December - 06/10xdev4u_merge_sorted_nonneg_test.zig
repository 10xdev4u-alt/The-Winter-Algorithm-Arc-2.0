const std = @import("std");
const solution = @import("10xdev4u_merge_sorted_nonneg.zig");

test "day 06 sample 1" {
    const got = try solution.solve(std.testing.allocator, "3 3\n-3 1 4\n0 2 5\n");
    defer std.testing.allocator.free(got);
    try std.testing.expectEqualStrings("0 1 2 4 5\n", got);
}

test "day 06 sample 2" {
    const got = try solution.solve(std.testing.allocator, "2 1\n-2 -1\n-5\n");
    defer std.testing.allocator.free(got);
    try std.testing.expectEqualStrings("[]\n", got);
}

test "day 06 sample 3" {
    const got = try solution.solve(std.testing.allocator, "0 1\n0\n");
    defer std.testing.allocator.free(got);
    try std.testing.expectEqualStrings("0\n", got);
}
