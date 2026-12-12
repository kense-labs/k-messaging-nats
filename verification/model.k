import std;
import messaging_nats from "..";
import net;

fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}
fn main() {
    for i in 128 { let s = "abcdefghijklmno"[..i % 16]; var out: u8[>..] = []; let ok = messaging_nats::encode("a", s, i / 16, out);
        let want = str("PUB a ", i % 16, "\r\n", s, "\r\n"); law(i, i % 16 <= i / 16, ok, if ok { out[..] == want[..] } else { out.len == 0 }); }
}
