import std;
import game_fsm from "..";

fn main() {
    var f = game_fsm::Fsm { state: 0, steps: 0 };
    assert(game_fsm::transition(f, 0).ok && f.state == 1);
    assert(game_fsm::transition(f, 1).ok && f.state == 2);

    let e = game_fsm::transition(f, 0);
    assert(!e.ok && e.rc == 2 && f.state == 2);
    assert(game_fsm::fsm_diagnostic(e.rc) == "undefined_fsm_transition");
    print("E2E OK");
}
