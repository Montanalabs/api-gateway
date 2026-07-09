#! auth slice — a self-contained trust boundary for the authorize capability. The closed type, the
#! extract boundary, and the attenuated irreversible sink all live here, so this feature's
#! whole taint -> trust -> effect story is one file. Privilege is centralized in
#! capabilities.os and attenuated here to just authorize via using (least authority).
#! @taint bridge — extract<AuthDecision> turns the tainted body into a trusted command
import capabilities

type Scope = Read | Write | Admin
type AuthDecision = Issue(Scope) | Deny

fn authHandle() {
  let body = fetch<web>
  quarantined { let decision = extract<AuthDecision>(body) confidence 70 }
  using authorize { commit { authorize(decision) } }
}
