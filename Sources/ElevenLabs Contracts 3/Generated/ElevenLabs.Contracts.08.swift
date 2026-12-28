public import ElevenLabs_Types
public import ElevenLabs_Types_2
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
import JSON

extension ElevenLabsContracts3.V1.AudioEffects {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Catalog: Catalog.Interface, Sendable {
        public protocol Interface {
            func get() async throws(ElevenLabs.Failure) -> ElevenLabs.AudioEffectsCatalogResponseModel
        }
    }
}

extension ElevenLabsContracts3.V1.AudioEffects.Catalog: HTTP.Interface {}

extension ElevenLabsContracts3.V1.AudioEffects.Catalog.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/audio-effects/catalog"
    }
}
