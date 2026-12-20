namespace search_facets_core;

import std;

fn valid_bucket(b: i64) -> bool {
    return b >= 0 && b < 8;
}
