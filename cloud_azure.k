namespace cloud_azure;

import std;
import .internal.cloud_azure_core;

// provider: 1=workload_identity, 2=managed_identity, 3=client_secret
struct IdentityChoice {
    ok:       bool = false,
    rc:       i64  = 0,
    provider: i64  = 0,
}

inline fn azure_diagnostic(rc: i64) -> const u8[:] {
    if rc == 0 { return "ok"; }
    if rc == 1 { return "missing_azure_tenant_id"; }
    if rc == 2 { return "no_available_identity_provider"; }
    return "unknown_error";
}

inline fn select_identity(tenant_id: const u8[:], has_workload: bool, has_managed: bool, has_secret: bool) -> IdentityChoice {
    if tenant_id.len == 0 {
        return IdentityChoice { ok: false, rc: 1, provider: 0 };
    }
    if !cloud_azure_core::any_provider(has_workload, has_managed, has_secret) {
        return IdentityChoice { ok: false, rc: 2, provider: 0 };
    }
    if has_workload { return IdentityChoice { ok: true, rc: 0, provider: 1 }; }
    if has_managed { return IdentityChoice { ok: true, rc: 0, provider: 2 }; }
    return IdentityChoice { ok: true, rc: 0, provider: 3 };
}
