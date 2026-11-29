const std = @import("std");
const solution = @import("10xdev4u_fuel_flow_intervals.zig");

test "day 21 sample 1" {
    const got = try solution.solve(std.testing.allocator, "3 2\n1 1 1\n");
    defer std.testing.allocator.free(got);
    try std.testing.expectEqualStrings("2\n", got);
}

test "day 21 sample 2" {
    const got = try solution.solve(std.testing.allocator, "3 3\n1 2 3\n");
    defer std.testing.allocator.free(got);
    try std.testing.expectEqualStrings("2\n", got);
}

test "day 21 sample 3" {
    const got = try solution.solve(std.testing.allocator, "3 0\n1 -1 0\n");
    defer std.testing.allocator.free(got);
    try std.testing.expectEqualStrings("3\n", got);
}
