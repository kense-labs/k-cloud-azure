import std;
import cloud_azure from "..";

fn main() {
    let r1 = cloud_azure::select_identity("tenant-1", true, true, true);
    assert(r1.ok && r1.provider == 1);
    let r2 = cloud_azure::select_identity("tenant-1", false, true, true);
    assert(r2.ok && r2.provider == 2);

    let none = cloud_azure::select_identity("tenant-1", false, false, false);
    assert(!none.ok && none.rc == 2);
    assert(cloud_azure::azure_diagnostic(none.rc) == "no_available_identity_provider");
    assert(cloud_azure::azure_diagnostic(99) == "unknown_error");
    let e1 = cloud_azure::select_identity("", true, true, true);
    assert(!e1.ok && e1.rc == 1);
    let r3 = cloud_azure::select_identity("tenant-1", false, false, true);
    assert(r3.ok && r3.provider == 3);
    print("E2E OK");
}
