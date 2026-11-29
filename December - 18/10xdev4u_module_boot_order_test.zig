const std = @import("std");
const solution = @import("10xdev4u_module_boot_order.zig");

test "day 18 sample 1" {
    const got = try solution.solve(std.testing.allocator, "4 4\n1 0\n2 0\n3 1\n3 2\n");
    defer std.testing.allocator.free(got);
    try std.testing.expectEqualStrings("3 1 2 0\n", got);
}

test "day 18 sample 2" {
    const got = try solution.solve(std.testing.allocator, "2 2\n0 1\n1 0\n");
    defer std.testing.allocator.free(got);
    try std.testing.expectEqualStrings("-1\n", got);
}

test "day 18 sample 3" {
    const got = try solution.solve(std.testing.allocator, "3 0\n");
    defer std.testing.allocator.free(got);
    try std.testing.expectEqualStrings("0 1 2\n", got);
}
