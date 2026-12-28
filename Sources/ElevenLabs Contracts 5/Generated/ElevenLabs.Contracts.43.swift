public import ElevenLabs_Types
public import ElevenLabs_Types_5
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
import JSON

extension ElevenLabsContracts5.V1.Reception.Reseller.Billing {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Upcoming: Upcoming.Interface, Sendable {
        public protocol Interface {
            func list() async throws(ElevenLabs.Failure) -> ElevenLabs.ResellerUpcomingPaymentsResponse
        }
    }
}

extension ElevenLabsContracts5.V1.Reception.Reseller.Billing.Upcoming: HTTP.Interface {}

extension ElevenLabsContracts5.V1.Reception.Reseller.Billing.Upcoming.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/reception/reseller/billing/upcoming"
    }
}
