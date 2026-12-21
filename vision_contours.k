namespace vision_contours;

import std;
import .internal.vision_contours_core;

struct ContourStats {
    ok:        bool = false,
    rc:        i64  = 0,
    area:      i64  = 0,
    perimeter: i64  = 0,
    min_x:     i64  = 0,
    max_x:     i64  = 0,
}

inline fn contours_diagnostic(rc: i64) -> const u8[:] {
    if rc == 0 { return "ok"; }
    return "invalid binary mask dimensions (1..64 pixels)";
}

inline fn trace_shapes(mask: const i64[:], w: i64, h: i64) -> ContourStats {
    if w < 1 || h < 1 || w * h > 64 || mask.len != w * h {
        return ContourStats { ok: false, rc: 1, .. };
    }
    var area:  i64 = 0;
    var perim: i64 = 0;
    var min_x: i64 = w;
    var max_x: i64 = -1;
    for r in 0..h {
        for c in 0..w {
            if mask[r * w + c] != 0 {
                area += 1;
                if c < min_x { min_x = c; }
                if c > max_x { max_x = c; }
                if vision_contours_core::is_boundary(mask, w, h, r, c) { perim += 1; }
            }
        }
    }
    if area == 0 { min_x = 0; max_x = 0; }
    return ContourStats { ok: true, rc: 0, area: area, perimeter: perim, min_x: min_x, max_x: max_x };
}
