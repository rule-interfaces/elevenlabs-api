public import ElevenLabs_Types
public import ElevenLabs_Types_5
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON

extension ElevenLabsContracts5.V1.Reception.Reseller {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct TierLadder: TierLadder.Interface, Sendable {
        public protocol Interface {
            func list() async throws(ElevenLabs.Failure) -> [ElevenLabs.ResellerTierResponse]
        }
    }
}

extension ElevenLabsContracts5.V1.Reception.Reseller.TierLadder: HTTP.Interface {}

extension ElevenLabsContracts5.V1.Reception.Reseller.TierLadder.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/reception/reseller/tier-ladder"
    }
}
