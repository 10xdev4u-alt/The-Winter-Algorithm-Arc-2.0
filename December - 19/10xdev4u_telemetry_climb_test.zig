const std = @import("std");
const solution = @import("10xdev4u_telemetry_climb.zig");

test "day 19 sample 1" {
    const got = try solution.solve(std.testing.allocator, "5\n1 3 5 4 7\n");
    defer std.testing.allocator.free(got);
    try std.testing.expectEqualStrings("4 2\n", got);
}

test "day 19 sample 2" {
    const got = try solution.solve(std.testing.allocator, "5\n2 2 2 2 2\n");
    defer std.testing.allocator.free(got);
    try std.testing.expectEqualStrings("1 5\n", got);
}

test "day 19 sample 3" {
    const got = try solution.solve(std.testing.allocator, "3\n5 4 3\n");
    defer std.testing.allocator.free(got);
    try std.testing.expectEqualStrings("1 3\n", got);
}
