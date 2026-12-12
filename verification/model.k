import std;
import http_client from "..";
import net;

fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}
fn main() {
    for i in 81 { var out = str("!"); let n = i / 9; let limit = i % 9; let s = "abcdefgh"[..n]; let ok = http_client::deliver(s, limit, out); law(i, n <= limit, ok, if n <= limit { out == str("!", s) } else { out == "!" }); }
}
