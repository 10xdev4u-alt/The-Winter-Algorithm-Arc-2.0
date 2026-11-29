const std = @import("std");
const solution = @import("10xdev4u_alternating_sensor.zig");

test "day 26 sample 1" {
    const got = try solution.solve(std.testing.allocator, "hit cog\n6\nhot\ndot\ndog\nlot\nlog\ncog\n");
    defer std.testing.allocator.free(got);
    try std.testing.expectEqualStrings("4 2\n", got);
}

test "day 26 sample 2" {
    const got = try solution.solve(std.testing.allocator, "aaa bba\n2\nbaa\nbba\n");
    defer std.testing.allocator.free(got);
    try std.testing.expectEqualStrings("2 1\n", got);
}

test "day 26 sample 3" {
    const got = try solution.solve(std.testing.allocator, "aa cc\n2\nba\ncc\n");
    defer std.testing.allocator.free(got);
    try std.testing.expectEqualStrings("-1 0\n", got);
}
