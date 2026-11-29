const std = @import("std");
const solution = @import("10xdev4u_count_routes.zig");

test "day 31 sample 1" {
    const got = try solution.solve(std.testing.allocator, "5\n2 3 6 8 4\n1 3 5\n");
    defer std.testing.allocator.free(got);
    try std.testing.expectEqualStrings("4\n", got);
}

test "day 31 sample 2" {
    const got = try solution.solve(std.testing.allocator, "3\n4 3 1\n1 0 6\n");
    defer std.testing.allocator.free(got);
    try std.testing.expectEqualStrings("5\n", got);
}

test "day 31 sample 3" {
    const got = try solution.solve(std.testing.allocator, "3\n5 2 1\n0 2 3\n");
    defer std.testing.allocator.free(got);
    try std.testing.expectEqualStrings("0\n", got);
}
