#! gateway slice — a self-contained trust boundary for the forward capability. The closed type, the
#! extract boundary, and the attenuated irreversible sink all live here, so this feature's
#! whole taint -> trust -> effect story is one file. Privilege is centralized in
#! capabilities.os and attenuated here to just forward via using (least authority).
#! @taint bridge — extract<RouteDecision> turns the tainted body into a trusted command
import capabilities

type Backend = Users | Orders | Billing
type RouteDecision = Send(Backend) | Reject

fn gatewayHandle() {
  let body = fetch<web>
  quarantined { let decision = extract<RouteDecision>(body) confidence 50 }
  using forward { commit { forward(decision) } }
}
