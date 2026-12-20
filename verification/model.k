import std;
import workflow_inputs from "..";

fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}

fn main() {
    var idx: i64 = 0;
    for kind in 1..4 {
        for req_i in 0..2 {
            for vi in 0..4 {
                let req = req_i == 1;
                let v = if vi == 0 { "" } else if vi == 1 { "true" } else if vi == 2 { "prod" } else { "bad" };
                let type_ok = vi == 0 || kind == 1 || (kind == 2 && vi == 1) || (kind == 3 && vi == 2);
                let exp = (vi > 0 || !req) && type_ok;
                let r = workflow_inputs::check_inputs(kind, req, v, "");
                let post = if exp { r.rc == 0 && !r.used_default } else { r.rc > 0 };
                law(idx, exp, r.ok, post);
                idx += 1;
            }
        }
    }
}
