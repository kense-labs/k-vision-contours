import std;
import vision_contours from "..";

fn main() {
    // 3x3 filled square -> area=9, perimeter=8 (center pixel is interior)
    let m = [1, 1, 1, 1, 1, 1, 1, 1, 1];
    let r = vision_contours::trace_shapes(m[..], 3, 3);
    assert(r.ok && r.area == 9 && r.perimeter == 8 && r.min_x == 0 && r.max_x == 2);

    let bad = vision_contours::trace_shapes(m[..], 0, 3);
    assert(!bad.ok && bad.rc == 1);
    assert(vision_contours::contours_diagnostic(bad.rc) == "invalid binary mask dimensions (1..64 pixels)");
    print("E2E OK");
}
