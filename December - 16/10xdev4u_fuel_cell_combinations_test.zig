const std = @import("std");
const solution = @import("10xdev4u_fuel_cell_combinations.zig");

test "day 16 sample 1" {
    const got = try solution.solve(std.testing.allocator, "3 11\n1 2 5\n");
    defer std.testing.allocator.free(got);
    try std.testing.expectEqualStrings("3 11\n", got);
}

test "day 16 sample 2" {
    const got = try solution.solve(std.testing.allocator, "1 3\n2\n");
    defer std.testing.allocator.free(got);
    try std.testing.expectEqualStrings("-1 0\n", got);
}

test "day 16 sample 3" {
    const got = try solution.solve(std.testing.allocator, "3 10\n1 5 10\n");
    defer std.testing.allocator.free(got);
    try std.testing.expectEqualStrings("1 4\n", got);
}
