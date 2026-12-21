namespace vision_contours_core;

import std;

inline fn is_boundary(mask: const i64[:], w: i64, h: i64, r: i64, c: i64) -> bool {
    if r == 0 || c == 0 || r == h - 1 || c == w - 1 { return true; }
    if mask[(r - 1) * w + c] == 0 { return true; }
    if mask[(r + 1) * w + c] == 0 { return true; }
    if mask[r * w + (c - 1)] == 0 { return true; }
    if mask[r * w + (c + 1)] == 0 { return true; }
    return false;
}
