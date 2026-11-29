const std = @import("std");
const solution = @import("10xdev4u_unique_paths.zig");

test "day 23 sample 1" {
    const got = try solution.solve(std.testing.allocator, "3 4\n1 0 0 0\n0 0 0 0\n0 0 2 -1\n");
    defer std.testing.allocator.free(got);
    try std.testing.expectEqualStrings("2\n", got);
}

test "day 23 sample 2" {
    const got = try solution.solve(std.testing.allocator, "3 4\n1 0 0 0\n0 0 0 0\n0 0 0 2\n");
    defer std.testing.allocator.free(got);
    try std.testing.expectEqualStrings("4\n", got);
}

test "day 23 sample 3" {
    const got = try solution.solve(std.testing.allocator, "2 2\n0 1\n2 0\n");
    defer std.testing.allocator.free(got);
    try std.testing.expectEqualStrings("0\n", got);
}
