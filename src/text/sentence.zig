//! Parser hints are lowercase clauses. Diagnostics print them as sentences.
const std = @import("std");

/// Writes `text` with an uppercase first letter and a final period.
pub const Sentence = struct {
    text: []const u8,
    pub fn format(self: Sentence, writer: *std.Io.Writer) std.Io.Writer.Error!void {
        if (self.text.len == 0) return;
        try writer.writeByte(std.ascii.toUpper(self.text[0]));
        try writer.writeAll(self.text[1..]);
        switch (self.text[self.text.len - 1]) {
            '.', '!', '?' => {},
            else => try writer.writeByte('.'),
        }
    }
};

test "parser hints print as sentences" {
    try std.testing.expectFmt("Close the element.", "{f}", .{Sentence{ .text = "close the element" }});
    try std.testing.expectFmt("'+' joins parts; use quotes.", "{f}", .{Sentence{ .text = "'+' joins parts; use quotes" }});
    try std.testing.expectFmt("Already a sentence.", "{f}", .{Sentence{ .text = "Already a sentence." }});
    try std.testing.expectFmt("", "{f}", .{Sentence{ .text = "" }});
}
