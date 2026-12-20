import std;
import workflow_inputs from "..";

fn main() {
    let ok = workflow_inputs::check_inputs(3, true, "", "staging");
    assert(ok.ok && ok.used_default);

    let miss = workflow_inputs::check_inputs(1, true, "", "");
    assert(!miss.ok && miss.rc == 2);
    assert(workflow_inputs::inputs_diagnostic(miss.rc) == "missing_required_input");

    let bad = workflow_inputs::check_inputs(2, true, "yes", "");
    assert(!bad.ok && bad.rc == 3);
    print("E2E OK");
}
