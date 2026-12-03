const std = @import("std");

pub fn read_input(io: std.Io, gpa: std.mem.Allocator) ![]u8 {
    const content = try std.Io.Dir.readFileAlloc(std.Io.Dir.cwd(), io, "input.txt", gpa, .unlimited);
    return content;
}

pub fn diff(current: u8, next: u8) u8 {
    var step: i16 = @as(i16, next) - @as(i16, current);
    if (step <= 0) {
        step += 6;
    }
    return @intCast(step);
}

pub fn create_table() [6][6]u8 {
    const array: [6][6]u8 = undefined;
    for (1..6) |i_value| {
        const i: u8 = @intCast(i_value);
        std.debug.print("line : {%d}", .{i});
        for (1..6) |j_value| {
            const j: u8 = @intCast(j_value);
            array[i][j] = diff(i, j);
            std.debug.print("{d}  ", .{array[i][j]});
        }
        std.debug.print("\n", .{});
    }
    return array;
}

pub fn main(init: std.process.Init) !void {
    const io = init.io;
    const gpa = init.gpa;

    const content = try read_input(io, gpa);
    defer gpa.free(content);

    const input = std.mem.trimEnd(u8, content, "\r\n\t");

    var number_list: std.ArrayList(u8) = .empty;
    defer number_list.deinit(gpa);

    var current: u8 = 1;
    var step_count: u64 = 0;

    for (input) |char| {
        std.debug.print("char is {d}\n", .{char});
        const val: u8 = switch (char) {
            'r' => 1,
            'o' => 2,
            'y' => 3,
            'g' => 4,
            'b' => 5,
            'v' => 6,
            else => unreachable,
        };
        if (val == current) {
            step_count += 6;
        } else {
            try number_list.append(gpa, val);
        }
    }

    std.mem.sort(u8, number_list.items, {}, std.sort.desc(u8));

    for (number_list.items) |next| {
        step_count += diff(current, next);
        current = next;
    }

    std.debug.print("step count is {d}\n", .{step_count});
}
