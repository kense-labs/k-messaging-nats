import std;
import messaging_nats from "..";
import net;

fn main() {
    let l = net::listen_tcp("127.0.0.1", 0); assert(l > 0); defer net::close(l);
    let c = net::connect_tcp("127.0.0.1", net::local_port(l), 1000); let peer = net::accept(l, 1000);
    assert(c > 0 && peer > 0); defer net::close(peer); defer net::close(c);
    assert(net::set_timeout(c, 1000, 1000) && net::set_timeout(peer, 1000, 1000));

    assert(!messaging_nats::publish_event(c, "a.*", "x", 2));
    for i in 3 { assert(messaging_nats::publish_event(c, "a.b", "x", 1)); }
    var b: u8[>..] = []; while b.len < 42 { assert(net::read(peer, b, 64) > 0); }
    assert(b[..] == "PUB a.b 1\r\nx\r\nPUB a.b 1\r\nx\r\nPUB a.b 1\r\nx\r\n");
    print("E2E OK");
}
