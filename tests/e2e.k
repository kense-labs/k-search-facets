import std;
import search_facets from "..";

fn main() {
    let bs: i64[4] = [2, 1, 2, 1];
    let r = search_facets::count_facets(bs[..], 4);
    assert(r.ok && r.active_buckets == 2 && r.top_bucket == 1 && r.top_count == 2);

    let bad_bs: i64[1] = [9];
    let bad = search_facets::count_facets(bad_bs[..], 1);
    assert(!bad.ok && bad.rc == 1);
    assert(search_facets::facets_diagnostic(bad.rc) == "invalid document count or facet bucket id");
    // edge coverage
    let inv = search_facets::count_facets(bs[..], -1);
    assert(!inv.ok && inv.rc == 1);
    print("E2E OK");
}
