namespace search_facets;

import std;
import .internal.search_facets_core;

struct FacetSummary {
    ok:             bool = false,
    rc:             i64  = 0,
    active_buckets: i64  = 0,
    top_bucket:     i64  = -1,
    top_count:      i64  = 0,
}

inline fn facets_diagnostic(rc: i64) -> const u8[:] {
    if rc == 0 { return "ok"; }
    return "invalid document count or facet bucket id";
}

inline fn count_facets(buckets: const i64[:], count: i64) -> FacetSummary {
    if count < 0 || count > buckets.len {
        return FacetSummary { ok: false, rc: 1, active_buckets: 0, top_bucket: -1, top_count: 0 };
    }
    var counts: i64[8] = [0; 8];
    for i in 0..count {
        if !search_facets_core::valid_bucket(buckets[i]) {
            return FacetSummary { ok: false, rc: 1, active_buckets: 0, top_bucket: -1, top_count: 0 };
        }
        counts[(buckets[i]) & 7] += 1;
    }
    var active:  i64 = 0;
    var top_b:   i64 = -1;
    var top_cnt: i64 = 0;
    for b in 0..8 {
        if counts[b] > 0 { active += 1; }
        if counts[b] > top_cnt {
            top_cnt = counts[b];
            top_b = b;
        }
    }
    return FacetSummary { ok: true, rc: 0, active_buckets: active, top_bucket: top_b, top_count: top_cnt };
}
