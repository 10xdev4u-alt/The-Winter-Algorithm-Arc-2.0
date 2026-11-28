const std = @import("std");
const solution = @import("10xdev4u_tri_flow.zig");

test "day 04 sample 1" {
    const got = try solution.solve(std.testing.allocator, "7\n1 3 5 4 2 6 8\n");
    defer std.testing.allocator.free(got);
    try std.testing.expectEqualStrings("true\n", got);
}

test "day 04 sample 2" {
    const got = try solution.solve(std.testing.allocator, "6\n1 2 3 4 5 6\n");
    defer std.testing.allocator.free(got);
    try std.testing.expectEqualStrings("false\n", got);
}

test "day 04 sample 3" {
    const got = try solution.solve(std.testing.allocator, "6\n1 4 3 2 5 4\n");
    defer std.testing.allocator.free(got);
    try std.testing.expectEqualStrings("false\n", got);
}
