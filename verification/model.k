import std;
import game_fsm from "..";

fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}

fn main() {
    var idx: i64 = 0;
    for st in 0..3 {
        for ev in 0..4 {
            var f = game_fsm::Fsm { state: st, steps: 0 };
            let res = game_fsm::transition(f, ev);
            let exp = (st == 0 && ev == 0) || (st == 1 && (ev == 1 || ev == 2)) || (st == 2 && ev == 2);
            let post = if exp {
                res.rc == 0 && res.steps == 1 && res.state >= 0
            } else {
                res.rc > 0 && f.state == st && f.steps == 0
            };
            law(idx, exp, res.ok, post);
            idx += 1;
        }
    }
}
