namespace messaging_nats;

import std;
import net;

fn encode(subject: const u8[:], data: const u8[:], limit: i64, out: u8[>..]&) -> bool {
    if subject.len == 0 || data.len > limit || starts_with(subject, ".") || ends_with(subject, ".") || find(subject, "..") >= 0 { return false; }
    for c in subject { if c <= 32 || c > 126 || c == '*' || c == '>' { return false; } }
    format(out, "PUB ", subject, " ", data.len, "\r\n", data, "\r\n"); return true;
}
inline fn publish_event(sock: i64, subject: const u8[:], data: const u8[:], limit: i64) -> bool {
    var b: u8[>..] = []; return encode(subject, data, limit, b) && net::write(sock, b) == b.len;
}
