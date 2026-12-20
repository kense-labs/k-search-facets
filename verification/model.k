import std;
import search_facets from "..";

fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}

fn main() {
    var idx: i64 = 0;
    for b0 in 0..3 {
        for b1 in 0..3 {
            for bad_i in 0..2 {
                let bs: i64[2] = [if bad_i == 1 { 9 } else { b0 }, b1];
                let exp = bad_i == 0;
                let wact = if b0 == b1 { 1 } else { 2 };
                let wtop_c = if b0 == b1 { 2 } else { 1 };
                let wtop_b = if b0 <= b1 { b0 } else { b1 };
                let r = search_facets::count_facets(bs[..], 2);
                let post = if exp {
                    r.rc == 0 && r.active_buckets == wact && r.top_bucket == wtop_b && r.top_count == wtop_c
                } else {
                    r.rc > 0 && r.top_bucket == -1
                };
                law(idx, exp, r.ok, post);
                idx += 1;
            }
        }
    }
}
