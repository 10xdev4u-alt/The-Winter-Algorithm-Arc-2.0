const std = @import("std");
const solution = @import("10xdev4u_cargo_balance_triples.zig");

test "day 13 sample 1" {
    const got = try solution.solve(std.testing.allocator, "6\n-1 0 1 2 -1 -4\n");
    defer std.testing.allocator.free(got);
    try std.testing.expectEqualStrings("2\n", got);
}

test "day 13 sample 2" {
    const got = try solution.solve(std.testing.allocator, "3\n0 1 1\n");
    defer std.testing.allocator.free(got);
    try std.testing.expectEqualStrings("0\n", got);
}

test "day 13 sample 3" {
    const got = try solution.solve(std.testing.allocator, "4\n0 0 0 0\n");
    defer std.testing.allocator.free(got);
    try std.testing.expectEqualStrings("1\n", got);
}
