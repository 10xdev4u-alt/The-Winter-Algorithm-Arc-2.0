const std = @import("std");
const solution = @import("10xdev4u_checkpoint_rectangle.zig");

test "day 27 sample 1" {
    const got = try solution.solve(std.testing.allocator, "3 1\n2 1 4\n2 1 2\n");
    defer std.testing.allocator.free(got);
    try std.testing.expectEqualStrings("5\n", got);
}

test "day 27 sample 2" {
    const got = try solution.solve(std.testing.allocator, "3 2\n2 1 4\n2 1 2\n");
    defer std.testing.allocator.free(got);
    try std.testing.expectEqualStrings("8\n", got);
}

test "day 27 sample 3" {
    const got = try solution.solve(std.testing.allocator, "2 0\n3 3\n2 1\n");
    defer std.testing.allocator.free(got);
    try std.testing.expectEqualStrings("9\n", got);
}
