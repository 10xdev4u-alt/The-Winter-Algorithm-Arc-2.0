const std = @import("std");
const solution = @import("10xdev4u_spore_spread.zig");

test "day 17 sample 1" {
    const got = try solution.solve(std.testing.allocator, "3 3\n2 1 1\n1 1 0\n0 1 1\n");
    defer std.testing.allocator.free(got);
    try std.testing.expectEqualStrings("4\n", got);
}

test "day 17 sample 2" {
    const got = try solution.solve(std.testing.allocator, "3 3\n2 1 1\n0 1 1\n1 0 1\n");
    defer std.testing.allocator.free(got);
    try std.testing.expectEqualStrings("-1\n", got);
}

test "day 17 sample 3" {
    const got = try solution.solve(std.testing.allocator, "1 1\n0\n");
    defer std.testing.allocator.free(got);
    try std.testing.expectEqualStrings("0\n", got);
}
