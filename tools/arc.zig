const std = @import("std");

const Io = std.Io;
const Allocator = std.mem.Allocator;
const Dir = std.Io.Dir;

const Case = struct {
    day: u8,
    number: u8,
    input: []const u8,
    output: []const u8,
};

const Work = struct {
    gpa: Allocator,
    arena: Allocator,
    io: Io,
    out: *Io.Writer,
    root: []const u8,
};

fn rootPath(w: Work, rel: []const u8) ![]const u8 {
    if (std.mem.eql(u8, w.root, ".")) return rel;
    return std.fmt.allocPrint(w.arena, "{s}/{s}", .{ w.root, rel });
}

fn findRoot(w: Work) ![]const u8 {
    var prefix: []const u8 = "";
    var i: usize = 0;
    while (i < 32) : (i += 1) {
        const candidate = if (prefix.len == 0)
            "tools/arc.zig"
        else
            try std.fmt.allocPrint(w.arena, "{s}/tools/arc.zig", .{prefix});
        if (Dir.cwd().statFile(w.io, candidate, .{})) |_| {
            return if (prefix.len == 0) "." else prefix;
        } else |_| {}
        prefix = if (prefix.len == 0) ".." else try std.fmt.allocPrint(w.arena, "{s}/..", .{prefix});
    }
    return ".";
}

fn scratchPath(w: Work, name: []const u8) ![]const u8 {
    return rootPath(w, try std.fmt.allocPrint(w.arena, ".arc-tmp/{s}", .{name}));
}

fn say(w: *Io.Writer, comptime fmt: []const u8, args: anytype) void {
    w.print(fmt, args) catch {};
}

fn trimBlock(s: []const u8) []const u8 {
    return std.mem.trim(u8, s, "\r\n \t");
}

fn normalize(s: []const u8) []const u8 {
    return std.mem.trimEnd(u8, s, "\r\n \t");
}

fn fenceChar(line: []const u8) ?u8 {
    if (std.mem.startsWith(u8, line, "```")) return '`';
    if (std.mem.startsWith(u8, line, "~~~")) return '~';
    return null;
}

fn appendQuoted(list: *std.ArrayListUnmanaged(u8), gpa: Allocator, s: []const u8) !void {
    try list.append(gpa, '"');
    for (s) |c| switch (c) {
        '\n' => try list.appendSlice(gpa, "\\n"),
        '\r' => try list.appendSlice(gpa, "\\r"),
        '\t' => try list.appendSlice(gpa, "\\t"),
        '"' => try list.appendSlice(gpa, "\\\""),
        '\\' => try list.appendSlice(gpa, "\\\\"),
        else => try list.append(gpa, c),
    };
    try list.append(gpa, '"');
}

fn titleForDay(w: Work, day: u8) ![]const u8 {
    const readme = try Dir.cwd().readFileAlloc(w.io, try rootPath(w, "README.md"), w.arena, .unlimited);
    const wanted = try std.fmt.allocPrint(w.arena, "December {d:0>2} - ", .{day});
    var split = std.mem.splitScalar(u8, readme, '\n');
    while (split.next()) |line| {
        if (std.mem.startsWith(u8, line, "## ")) {
            if (std.mem.indexOf(u8, line, wanted)) |idx| {
                return try w.arena.dupe(u8, line[idx + wanted.len ..]);
            }
        }
    }
    return "Unknown Problem";
}

fn sectionForDay(w: Work, day: u8) ![]const u8 {
    const readme = try Dir.cwd().readFileAlloc(w.io, try rootPath(w, "README.md"), w.arena, .unlimited);
    const heading = try std.fmt.allocPrint(w.arena, "## December {d:0>2} - ", .{day});
    var lines: std.ArrayListUnmanaged([]const u8) = .empty;
    var split = std.mem.splitScalar(u8, readme, '\n');
    var active = false;
    while (split.next()) |line| {
        if (std.mem.startsWith(u8, line, heading)) {
            active = true;
            continue;
        }
        if (active and std.mem.startsWith(u8, line, "## ")) break;
        if (active and !std.mem.eql(u8, std.mem.trim(u8, line, "\r"), "### Problem Statement")) {
            try lines.append(w.arena, line);
        }
    }
    const joined = try std.mem.join(w.arena, "\n", lines.items);
    return std.mem.trim(u8, joined, "\r\n");
}

fn stripDayExtras(w: Work, root: []const u8, day: u8) !void {
    const name = try dayDir(w, day);
    const path = try std.fmt.allocPrint(w.arena, "{s}/{s}", .{ root, name });
    var dir = Dir.cwd().openDir(w.io, path, .{ .iterate = true }) catch return;
    defer dir.close(w.io);
    var names: std.ArrayListUnmanaged([]const u8) = .empty;
    var it = dir.iterate();
    while (try it.next(w.io)) |entry| try names.append(w.arena, try w.arena.dupe(u8, entry.name));
    for (names.items) |n| {
        if (std.mem.eql(u8, n, "README.md") or std.mem.endsWith(u8, n, "_test.zig")) {
            Dir.cwd().deleteFile(w.io, try std.fmt.allocPrint(w.arena, "{s}/{s}", .{ path, n })) catch {};
        }
    }
}

fn parseReadme(w: Work) ![]Case {
    const readme = try Dir.cwd().readFileAlloc(w.io, try rootPath(w, "README.md"), w.arena, .unlimited);
    var lines: std.ArrayListUnmanaged([]const u8) = .empty;
    var split = std.mem.splitScalar(u8, readme, '\n');
    while (split.next()) |line| try lines.append(w.arena, line);

    var inputs: std.AutoHashMapUnmanaged(u16, []const u8) = .empty;
    var cases: std.ArrayListUnmanaged(Case) = .empty;
    var day: u8 = 0;
    var i: usize = 0;
    while (i < lines.items.len) {
        const line = lines.items[i];
        if (std.mem.startsWith(u8, line, "## December ") and line.len >= 14) {
            day = std.fmt.parseInt(u8, line[12..14], 10) catch 0;
            i += 1;
            continue;
        }
        const prefix: ?[]const u8 = if (std.mem.startsWith(u8, line, "### Sample Input "))
            "### Sample Input "
        else if (std.mem.startsWith(u8, line, "### Sample Output "))
            "### Sample Output "
        else
            null;
        if (prefix == null or day == 0) {
            i += 1;
            continue;
        }
        const kind_input = prefix.?[11] == 'I';
        const num = std.fmt.parseInt(u8, std.mem.trim(u8, line[prefix.?.len..], " \t"), 10) catch 0;

        var j = i + 1;
        while (j < lines.items.len and fenceChar(lines.items[j]) == null) j += 1;
        if (j == lines.items.len) {
            i += 1;
            continue;
        }
        const marker = fenceChar(lines.items[j]).?;
        j += 1;
        const start = j;
        while (j < lines.items.len) {
            const f = fenceChar(lines.items[j]);
            if (f != null and f.? == marker) break;
            j += 1;
        }
        const raw_block = trimBlock(std.mem.join(w.arena, "\n", lines.items[start..j]) catch "");
        const block = if (raw_block.len == 0) raw_block else try std.fmt.allocPrint(w.arena, "{s}\n", .{raw_block});
        const key: u16 = @as(u16, day) * 100 + num;
        if (kind_input) {
            try inputs.put(w.arena, key, block);
        } else if (inputs.get(key)) |input| {
            try cases.append(w.arena, .{ .day = day, .number = num, .input = input, .output = block });
        }
        i = if (j < lines.items.len) j + 1 else j;
    }

    if (cases.items.len != 83) say(w.out, "WARNING: parsed {d} sample cases, expected 83\n", .{cases.items.len});
    return cases.items;
}

fn dayDir(w: Work, day: u8) ![]const u8 {
    return rootPath(w, try std.fmt.allocPrint(w.arena, "December - {d:0>2}", .{day}));
}

fn findSolution(w: Work, day: u8) !?[]const u8 {
    const name = try dayDir(w, day);
    var dir = Dir.cwd().openDir(w.io, name, .{ .iterate = true }) catch return null;
    defer dir.close(w.io);
    var it = dir.iterate();
    while (try it.next(w.io)) |entry| {
        if (entry.kind == .file and std.mem.endsWith(u8, entry.name, ".zig") and !std.mem.endsWith(u8, entry.name, "_test.zig")) {
            return try std.fmt.allocPrint(w.arena, "{s}/{s}", .{ name, entry.name });
        }
    }
    return null;
}

fn command(w: Work, argv: []const []const u8) !std.process.RunResult {
    return std.process.run(w.arena, w.io, .{ .argv = argv });
}

fn runOne(w: Work, binary: []const u8, input_path: []const u8) !struct { stdout: []const u8, stderr: []const u8, ok: bool } {
    const in_file = try Dir.cwd().openFile(w.io, input_path, .{});
    defer in_file.close(w.io);
    var child = try std.process.spawn(w.io, .{
        .argv = &.{binary},
        .stdin = .{ .file = in_file },
        .stdout = .pipe,
        .stderr = .pipe,
    });
    defer child.kill(w.io);

    var out_buf: [65536]u8 = undefined;
    var out_reader = child.stdout.?.reader(w.io, &out_buf);
    const stdout = try out_reader.interface.readAllocShort(w.arena, 16 * 1024 * 1024);
    var err_buf: [8192]u8 = undefined;
    var err_reader = child.stderr.?.reader(w.io, &err_buf);
    const stderr = try err_reader.interface.readAllocShort(w.arena, 1024 * 1024);
    const term = try child.wait(w.io);
    return .{ .stdout = stdout, .stderr = stderr, .ok = term.success() };
}

fn prepareWorkDir(w: Work, path: []const u8) !void {
    Dir.cwd().deleteTree(w.io, path) catch {};
    try Dir.cwd().createDirPath(w.io, path);
}

fn testDay(w: Work, day: u8) !bool {
    const name = try dayDir(w, day);
    var dir = Dir.cwd().openDir(w.io, name, .{ .iterate = true }) catch return false;
    defer dir.close(w.io);
    var ok = true;
    var it = dir.iterate();
    while (try it.next(w.io)) |entry| {
        if (entry.kind != .file or !std.mem.endsWith(u8, entry.name, ".zig")) continue;
        const path = try std.fmt.allocPrint(w.arena, "{s}/{s}", .{ name, entry.name });
        const result = try command(w, &.{ "zig", "test", path });
        if (result.term.success()) {
            const detail = std.mem.trimEnd(u8, try std.fmt.allocPrint(w.arena, "{s}{s}", .{ result.stdout, result.stderr }), "\r\n \t");
            say(w.out, "PASS day {d:0>2} zig test {s}\n{s}\n", .{ day, entry.name, detail });
        } else {
            say(w.out, "FAIL day {d:0>2} zig test {s}\n{s}", .{ day, entry.name, result.stderr });
            ok = false;
        }
    }
    return ok;
}

fn parseSelection(spec: []const u8) ![32]bool {
    var selected: [32]bool = undefined;
    for (&selected) |*v| v.* = false;
    var parts = std.mem.splitScalar(u8, spec, ',');
    while (parts.next()) |part| {
        const token = std.mem.trim(u8, part, " \t");
        if (std.mem.indexOfScalar(u8, token, '-')) |dash| {
            const first = std.fmt.parseInt(u8, token[0..dash], 10) catch return error.BadArguments;
            const last = std.fmt.parseInt(u8, token[dash + 1 ..], 10) catch return error.BadArguments;
            if (first < 1 or last > 31 or first > last) return error.BadArguments;
            var d = first;
            while (d <= last) : (d += 1) selected[d] = true;
        } else {
            const d = std.fmt.parseInt(u8, token, 10) catch return error.BadArguments;
            if (d < 1 or d > 31) return error.BadArguments;
            selected[d] = true;
        }
    }
    return selected;
}

fn runVerify(w: Work, selected: *const [32]bool) !bool {
    say(w.out, "== zig fmt ==\n", .{});
    const fmt = try command(w, &.{ "zig", "fmt", "--check", w.root });
    if (!fmt.term.success()) {
        say(w.out, "FAIL: zig fmt\n{s}", .{fmt.stderr});
        return false;
    }
    say(w.out, "clean\n", .{});

    const cases = try parseReadme(w);
    const scratch = try scratchPath(w, "work");
    try prepareWorkDir(w, scratch);
    const input_path = try std.fmt.allocPrint(w.arena, "{s}/stdin.txt", .{scratch});

    var passed: usize = 0;
    var failed: usize = 0;
    var pending: usize = 0;

    var focus_count: usize = 0;
    for (selected[1..]) |yes| {
        if (yes) focus_count += 1;
    }
    if (focus_count < 31) {
        say(w.out, "FOCUS: ", .{});
        var f: u8 = 1;
        var first = true;
        while (f <= 31) : (f += 1) {
            if (!selected[f]) continue;
            if (!first) say(w.out, ",", .{});
            say(w.out, "{d:0>2}", .{f});
            first = false;
        }
        say(w.out, "\n", .{});
    }

    say(w.out, "== zig test + golden sample cases ==\n", .{});
    var day: u8 = 1;
    while (day <= 31) : (day += 1) {
        if (!selected[day]) continue;
        const solution = try findSolution(w, day);
        if (solution == null) {
            say(w.out, "PENDING day {d:0>2}: no solution yet\n", .{day});
            pending += 1;
            continue;
        }

        if (try testDay(w, day)) {
            passed += 1;
        } else {
            failed += 1;
        }

        const binary = try std.fmt.allocPrint(w.arena, "{s}/day{d:0>2}", .{ scratch, day });
        const build = try command(w, &.{ "zig", "build-exe", solution.?, try std.fmt.allocPrint(w.arena, "-femit-bin={s}", .{binary}), "-O", "ReleaseSafe" });
        if (!build.term.success()) {
            say(w.out, "FAIL day {d:0>2}: build\n{s}", .{ day, build.stderr });
            failed += 1;
            continue;
        }

        for (cases) |c| {
            if (c.day != day) continue;
            try Dir.cwd().writeFile(w.io, .{ .sub_path = input_path, .data = c.input });
            const result = runOne(w, binary, input_path) catch |err| {
                say(w.out, "FAIL day {d:0>2} case {d}: {s}\n", .{ day, c.number, @errorName(err) });
                failed += 1;
                continue;
            };
            if (!result.ok) {
                say(w.out, "FAIL day {d:0>2} case {d}: program exited abnormally\n{s}", .{ day, c.number, result.stderr });
                failed += 1;
            } else if (!std.mem.eql(u8, normalize(result.stdout), normalize(c.output))) {
                say(w.out, "FAIL day {d:0>2} case {d}: stdout mismatch\n  want: '{s}'\n  got:  '{s}'\n", .{ day, c.number, normalize(c.output), normalize(result.stdout) });
                failed += 1;
            } else {
                say(w.out, "PASS day {d:0>2} case {d}: '{s}'\n", .{ day, c.number, normalize(result.stdout) });
                passed += 1;
            }
        }
    }

    say(w.out, "\n{d} checks passed; {d} failed; {d} day(s) pending\n", .{ passed, failed, pending });
    return failed == 0;
}

fn runNew(w: Work, day_arg: []const u8, slug: []const u8) !void {
    const day = std.fmt.parseInt(u8, day_arg, 10) catch {
        say(w.out, "Usage: arc new <day 1-31> <slug>\n", .{});
        return error.BadArguments;
    };
    const dir_name = try dayDir(w, day);
    try Dir.cwd().createDirPath(w.io, dir_name);
    const basename = try std.fmt.allocPrint(w.arena, "10xdev4u_{s}.zig", .{slug});
    const path = try std.fmt.allocPrint(w.arena, "{s}/{s}", .{ dir_name, basename });
    if (Dir.cwd().statFile(w.io, path, .{})) |_| {
        say(w.out, "Already exists: {s}\n", .{path});
        return error.AlreadyExists;
    } else |_| {}

    const template =
        \\const std = @import("std");
        \\
        \\// Pure logic: return the program's exact stdout for the given stdin.
        \\// Keep all I/O in main() so tests can call solve() directly.
        \\pub fn solve(allocator: std.mem.Allocator, input: []const u8) ![]u8 {
        \\    _ = input;
        \\    return std.fmt.allocPrint(allocator, "TODO\n", .{});
        \\}
        \\
        \\pub fn main() !void {
        \\    var threaded = std.Io.Threaded.init(std.heap.page_allocator, .{});
        \\    defer threaded.deinit();
        \\    const io = threaded.io();
        \\
        \\    var in_buf: [65536]u8 = undefined;
        \\    var in_reader = std.Io.File.stdin().reader(io, &in_buf);
        \\    const input = try in_reader.interface.readAllocShort(std.heap.page_allocator, 16 * 1024 * 1024);
        \\    defer std.heap.page_allocator.free(input);
        \\
        \\    const output = try solve(std.heap.page_allocator, input);
        \\    defer std.heap.page_allocator.free(output);
        \\
        \\    var out_buf: [65536]u8 = undefined;
        \\    var out_writer = std.Io.File.stdout().writer(io, &out_buf);
        \\    try out_writer.interface.writeAll(output);
        \\    try out_writer.interface.flush();
        \\}
        \\
    ;
    try Dir.cwd().writeFile(w.io, .{ .sub_path = path, .data = template });

    // Table-driven Zig tests, one per README sample case.
    var blob: std.ArrayListUnmanaged(u8) = .empty;
    try blob.appendSlice(w.arena, "const std = @import(\"std\");\nconst solution = @import(\"");
    try blob.appendSlice(w.arena, basename);
    try blob.appendSlice(w.arena, "\");\n\n");
    const cases = try parseReadme(w);
    for (cases) |c| {
        if (c.day != day) continue;
        try blob.appendSlice(w.arena, try std.fmt.allocPrint(w.arena, "test \"day {d:0>2} sample {d}\" {{\n    const got = try solution.solve(std.testing.allocator, ", .{ day, c.number }));
        try appendQuoted(&blob, w.arena, c.input);
        try blob.appendSlice(w.arena, ");\n    defer std.testing.allocator.free(got);\n    try std.testing.expectEqualStrings(");
        try appendQuoted(&blob, w.arena, c.output);
        try blob.appendSlice(w.arena, ", got);\n}\n\n");
    }
    const test_path = try std.fmt.allocPrint(w.arena, "{s}/10xdev4u_{s}_test.zig", .{ dir_name, slug });
    try Dir.cwd().writeFile(w.io, .{ .sub_path = test_path, .data = blob.items });

    // Per-day README in the same shape as last year's main branch: badges,
    // problem statement from the root README, approach and complexity TODOs.
    const title = try titleForDay(w, day);
    const section = try sectionForDay(w, day);
    const readme_text = try std.fmt.allocPrint(w.arena,
        \\# Day {d:0>2}: {s}
        \\
        \\![Language](https://img.shields.io/badge/Language-Zig_0.17-f7a41f?style=flat-square&logo=zig)
        \\![Difficulty](https://img.shields.io/badge/Difficulty-TODO-yellow?style=flat-square)
        \\![Complexity](https://img.shields.io/badge/Time-TODO-orange?style=flat-square)
        \\
        \\## 📜 Problem Statement
        \\
        \\{s}
        \\
        \\---
        \\
        \\## 🧠 The Engineering Approach
        \\
        \\### 🚫 The Naive Approach (Brute Force)
        \\TODO: describe the brute-force idea and why it is too slow.
        \\
        \\### ✅ The Optimized Approach
        \\TODO: describe the chosen algorithm and why it beats brute force.
        \\
        \\---
        \\
        \\### 📊 Complexity Analysis
        \\* **Time Complexity:** TODO
        \\* **Space Complexity:** TODO
        \\
    , .{ day, title, section });
    const readme_path = try std.fmt.allocPrint(w.arena, "{s}/README.md", .{dir_name});
    try Dir.cwd().writeFile(w.io, .{ .sub_path = readme_path, .data = readme_text });

    const formatted = try command(w, &.{ "zig", "fmt", path, test_path });
    if (!formatted.term.success()) say(w.out, "WARNING: zig fmt failed on generated files\n{s}", .{formatted.stderr});

    say(w.out, "Created:\n  {s}\n  {s}\n  {s}\n\nGolden cases:\n", .{ path, test_path, readme_path });
    for (cases) |c| {
        if (c.day == day) say(w.out, "  case {d}: expected '{s}'\n", .{ c.number, normalize(c.output) });
    }
}

fn runParse(w: Work) !void {
    const cases = try parseReadme(w);
    var days: std.AutoHashMapUnmanaged(u8, void) = .empty;
    for (cases) |c| try days.put(w.arena, c.day, {});
    say(w.out, "Parsed {d} sample cases across {d} days from README.md\n", .{ cases.len, days.count() });
}

fn runSync(w: Work, day_arg: []const u8, suffix: []const u8) !void {
    const day = std.fmt.parseInt(u8, day_arg, 10) catch {
        say(w.out, "Usage: arc sync <day 1-31>\n", .{});
        return error.BadArguments;
    };
    var n: u8 = 1;
    while (n <= day) : (n += 1) {
        if (try findSolution(w, n) == null) {
            say(w.out, "error: day {d:0>2} has no solution\n", .{n});
            return error.MissingSolutions;
        }
    }
    const branch = if (suffix.len == 0)
        try std.fmt.allocPrint(w.arena, "sync/day-{d:0>2}", .{day})
    else
        try std.fmt.allocPrint(w.arena, "sync/day-{d:0>2}-{s}", .{ day, suffix });
    const message = try std.fmt.allocPrint(w.arena, "chore(submission): day {d:0>2} code-only sync", .{day});
    const tmp = try rootPath(w, try std.fmt.allocPrint(w.arena, ".arc-tmp/sync-{d:0>2}", .{day}));
    try prepareWorkDir(w, tmp);

    const remote = try command(w, &.{ "git", "remote", "get-url", "origin" });
    const url = std.mem.trim(u8, remote.stdout, "\r\n");
    _ = try commandWithDir(w, tmp, &.{ "git", "init", "-q" });
    _ = try commandWithDir(w, tmp, &.{ "git", "remote", "add", "origin", url });
    _ = try commandWithDir(w, tmp, &.{ "git", "fetch", "-q", "origin" });
    const sub = try commandWithDir(w, tmp, &.{ "git", "rev-parse", "--verify", "origin/submission" });
    const base = if (sub.term.success()) "origin/submission" else "origin/main";
    _ = try commandWithDir(w, tmp, &.{ "git", "checkout", "-q", "-b", branch, base });

    for ([_][]const u8{ "tools", ".github", "verify", "scripts" }) |name| {
        Dir.cwd().deleteTree(w.io, try std.fmt.allocPrint(w.arena, "{s}/{s}", .{ tmp, name })) catch {};
    }
    var d: u8 = 1;
    while (d <= 31) : (d += 1) try stripDayExtras(w, tmp, d);

    // Copy the real solution files from main into the code-only tree.
    var copy_day: u8 = 1;
    while (copy_day <= 31) : (copy_day += 1) {
        const maybe = try findSolution(w, copy_day);
        if (maybe) |src| {
            const slash = std.mem.lastIndexOfScalar(u8, src, '/') orelse 0;
            const filename = src[slash + 1 ..];
            const folder = try std.fmt.allocPrint(w.arena, "December - {d:0>2}", .{copy_day});
            const dst = try std.fmt.allocPrint(w.arena, "{s}/{s}/{s}", .{ tmp, folder, filename });
            const data = try Dir.cwd().readFileAlloc(w.io, src, w.arena, .unlimited);
            try Dir.cwd().writeFile(w.io, .{ .sub_path = dst, .data = data });
        }
    }

    _ = try commandWithDir(w, tmp, &.{ "git", "add", "-A" });
    _ = try commandWithDir(w, tmp, &.{ "git", "-c", "user.name=10xdev4u-alt", "-c", "user.email=10xdev4u@gmail.com", "commit", "-q", "--allow-empty", "-m", message });
    _ = try commandWithDir(w, tmp, &.{ "git", "push", "-f", "origin", try std.fmt.allocPrint(w.arena, "HEAD:refs/heads/{s}", .{branch}) });
    say(w.out, "Pushed {s}\nCommit: {s}\n\nOpen PR:\n  base: submission\n  head: {s}\n  title: {s}\n", .{ branch, message, branch, message });
}

fn runPublish(w: Work) !void {
    var all_days: [32]bool = undefined;
    for (&all_days) |*v| v.* = true;
    if (!try runVerify(w, &all_days)) return error.VerifyFailed;

    var count: usize = 0;
    var day: u8 = 1;
    while (day <= 31) : (day += 1) {
        if (try findSolution(w, day) != null) count += 1;
    }
    if (count != 31) {
        say(w.out, "error: found {d} solutions, need 31\n", .{count});
        return error.MissingSolutions;
    }
    const status = try command(w, &.{ "git", "status", "--porcelain" });
    if (status.stdout.len != 0) {
        say(w.out, "error: working tree is dirty; commit before publishing\n", .{});
        return error.DirtyTree;
    }

    const scratch = try scratchPath(w, "publish");
    try prepareWorkDir(w, scratch);
    const tree = try std.fmt.allocPrint(w.arena, "{s}/tree", .{scratch});
    const tar = try std.fmt.allocPrint(w.arena, "{s}/src.tar", .{scratch});
    try Dir.cwd().createDirPath(w.io, tree);
    _ = try command(w, &.{ "git", "archive", "--format=tar", try std.fmt.allocPrint(w.arena, "--output={s}", .{tar}), "HEAD" });
    _ = try command(w, &.{ "tar", "-xf", tar, "-C", tree });

    for ([_][]const u8{ "scripts", "tools", "verify", ".github" }) |name| {
        Dir.cwd().deleteTree(w.io, try std.fmt.allocPrint(w.arena, "{s}/{s}", .{ tree, name })) catch {};
    }
    var strip_day: u8 = 1;
    while (strip_day <= 31) : (strip_day += 1) try stripDayExtras(w, tree, strip_day);
    const head = try command(w, &.{ "git", "rev-parse", "HEAD" });
    const sha = std.mem.trim(u8, head.stdout, "\r\n");

    _ = try commandWithDir(w, tree, &.{ "git", "init", "-q" });
    _ = try commandWithDir(w, tree, &.{ "git", "add", "." });
    _ = try commandWithDir(w, tree, &.{ "git", "-c", "user.name=10xdev4u-alt", "-c", "user.email=10xdev4u@gmail.com", "commit", "-q", "-m", try std.fmt.allocPrint(w.arena, "Generated from main@{s} - 31 solutions, 83/83 samples pass", .{sha}) });
    const local = try commandWithDir(w, tree, &.{ "git", "rev-parse", "HEAD" });
    const commit = std.mem.trim(u8, local.stdout, "\r\n");
    const remote = try command(w, &.{ "git", "remote", "get-url", "origin" });
    const url = std.mem.trim(u8, remote.stdout, "\r\n");
    _ = try commandWithDir(w, tree, &.{ "git", "push", "-f", url, try std.fmt.allocPrint(w.arena, "HEAD:refs/heads/submission", .{}) });
    const verify_remote = try command(w, &.{ "git", "ls-remote", url, "refs/heads/submission" });
    if (!std.mem.startsWith(u8, verify_remote.stdout, commit)) {
        say(w.out, "error: remote SHA does not match local {s}\n{s}", .{ commit, verify_remote.stdout });
        return error.PushMismatch;
    }
    say(w.out, "submission -> {s}\nverified remote == local\n", .{commit});
}

fn commandWithDir(w: Work, dir_path: []const u8, argv: []const []const u8) !std.process.RunResult {
    return std.process.run(w.arena, w.io, .{ .argv = argv, .cwd = .{ .path = dir_path } });
}

pub fn main(init: std.process.Init) !void {
    var buf: [8192]u8 = undefined;
    var writer = std.Io.File.stdout().writer(init.io, &buf);
    defer writer.interface.flush() catch {};
    var w = Work{ .gpa = init.gpa, .arena = init.arena.allocator(), .io = init.io, .out = &writer.interface, .root = "." };
    w.root = try findRoot(w);
    const arena = init.arena.allocator();
    const args = try init.minimal.args.toSlice(arena);
    const cmd = if (args.len > 1) args[1] else "verify";

    if (std.mem.eql(u8, cmd, "parse")) {
        try runParse(w);
    } else if (std.mem.eql(u8, cmd, "new")) {
        if (args.len < 4) {
            say(w.out, "Usage: arc new <day> <slug>\n", .{});
            return error.BadArguments;
        }
        try runNew(w, args[2], args[3]);
    } else if (std.mem.eql(u8, cmd, "sync")) {
        if (args.len < 3) {
            say(w.out, "Usage: arc sync <day>\n", .{});
            return error.BadArguments;
        }
        try runSync(w, args[2], if (args.len > 3) args[3] else "");
    } else if (std.mem.eql(u8, cmd, "publish")) {
        try runPublish(w);
    } else if (std.mem.eql(u8, cmd, "verify")) {
        var selected: [32]bool = undefined;
        for (&selected) |*v| v.* = true;
        if (args.len > 2) selected = try parseSelection(args[2]);
        if (!try runVerify(w, &selected)) return error.VerifyFailed;
        say(w.out, "ALL CHECKS PASSED\n", .{});
    } else {
        say(w.out, "Usage: arc <parse|new|verify [day|range|list]|sync|publish> [args]\n", .{});
        return error.BadArguments;
    }
    try writer.interface.flush();
}
