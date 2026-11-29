const std = @import("std");
const solution = @import("10xdev4u_peak_window_baseline.zig");

test "day 28 sample 1" {
    const got = try solution.solve(std.testing.allocator, "8 3\n1 3 -1 -3 5 3 6 7\n");
    defer std.testing.allocator.free(got);
    try std.testing.expectEqualStrings("6 5\n", got);
}

test "day 28 sample 2" {
    const got = try solution.solve(std.testing.allocator, "3 2\n2 2 2\n");
    defer std.testing.allocator.free(got);
    try std.testing.expectEqualStrings("2 0\n", got);
}

test "day 28 sample 3" {
    const got = try solution.solve(std.testing.allocator, "4 2\n5 1 4 2\n");
    defer std.testing.allocator.free(got);
    try std.testing.expectEqualStrings("2 2\n", got);
}
