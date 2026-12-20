import std;
import cloud_azure from "..";

fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}

fn main() {
    var idx: i64 = 0;
    for ti in 0..2 {
        for mask in 0..8 {
            let tid = if ti == 1 { "t-01" } else { "" };
            let w = (mask & 1) != 0;
            let m = (mask & 2) != 0;
            let s = (mask & 4) != 0;
            let exp = ti == 1 && mask > 0;
            let wp = if w { 1 } else if m { 2 } else if s { 3 } else { 0 };
            let r = cloud_azure::select_identity(tid, w, m, s);
            let post = if exp { r.rc == 0 && r.provider == wp } else { r.rc > 0 && r.provider == 0 };
            law(idx, exp, r.ok, post);
            idx += 1;
        }
    }
}
