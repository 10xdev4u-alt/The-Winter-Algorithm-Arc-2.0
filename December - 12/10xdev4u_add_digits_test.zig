const std = @import("std");
const solution = @import("10xdev4u_add_digits.zig");

test "day 12 sample 1" {
    const got = try solution.solve(std.testing.allocator, "38\n");
    defer std.testing.allocator.free(got);
    try std.testing.expectEqualStrings("2\n", got);
}

test "day 12 sample 2" {
    const got = try solution.solve(std.testing.allocator, "999\n");
    defer std.testing.allocator.free(got);
    try std.testing.expectEqualStrings("9\n", got);
}
