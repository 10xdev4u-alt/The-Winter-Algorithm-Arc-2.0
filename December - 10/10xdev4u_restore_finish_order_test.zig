const std = @import("std");
const solution = @import("10xdev4u_restore_finish_order.zig");

test "day 10 sample 1" {
    const got = try solution.solve(std.testing.allocator, "5 3\n3 1 2 5 4\n1 3 4\n");
    defer std.testing.allocator.free(got);
    try std.testing.expectEqualStrings("3 1 4\n", got);
}

test "day 10 sample 2" {
    const got = try solution.solve(std.testing.allocator, "5 2\n1 4 5 3 2\n2 5\n");
    defer std.testing.allocator.free(got);
    try std.testing.expectEqualStrings("5 2\n", got);
}
