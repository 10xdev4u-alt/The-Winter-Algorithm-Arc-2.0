const std = @import("std");
const solution = @import("10xdev4u_reactor_rod.zig");

test "day 25 sample 1" {
    const got = try solution.solve(std.testing.allocator, "7 2\n2 4\n");
    defer std.testing.allocator.free(got);
    try std.testing.expectEqualStrings("65\n", got);
}

test "day 25 sample 2" {
    const got = try solution.solve(std.testing.allocator, "5 1\n1\n");
    defer std.testing.allocator.free(got);
    try std.testing.expectEqualStrings("25\n", got);
}

test "day 25 sample 3" {
    const got = try solution.solve(std.testing.allocator, "10 0\n");
    defer std.testing.allocator.free(got);
    try std.testing.expectEqualStrings("0\n", got);
}
