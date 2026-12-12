import std;
import http_client from "..";
import net;

fn main() {
    let l = net::listen_tcp("127.0.0.1", 0); assert(l > 0); defer net::close(l);
    for i in 2 { let c = net::connect_tcp("127.0.0.1", net::local_port(l), 1000); let peer = net::accept(l, 1000); assert(peer > 0); defer net::close(peer);
        let response = "HTTP/1.1 200 OK\r\nContent-Length: 5\r\n\r\nhello"; assert(net::write(peer, response) == response.len);
        var out: u8[>..] = []; let result = http_client::send(c, "localhost", "/", 4 + i, 1000, out);
        if i == 0 { assert(result == -2 && out.len == 0); } else { assert(result == 200 && out == "hello"); }
        var request: u8[>..] = []; assert(net::read(peer, request, 256) > 0 && starts_with(request, "GET / HTTP/1.1")); }
    print("E2E OK");
}
