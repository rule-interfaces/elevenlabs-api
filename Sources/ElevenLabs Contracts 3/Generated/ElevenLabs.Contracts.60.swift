public import ElevenLabs_Types
public import ElevenLabs_Types_3
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
import JSON

extension ElevenLabsContracts3.V1.Dubbing.Resource.Speaker {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct SimilarVoices: SimilarVoices.Interface, Sendable {
        public protocol Interface {
            func get(dubbingId: String, speakerId: String) async throws(ElevenLabs.Failure) -> ElevenLabs.SimilarVoicesForSpeakerResponse
        }
    }
}

extension ElevenLabsContracts3.V1.Dubbing.Resource.Speaker.SimilarVoices: HTTP.Interface {}

extension ElevenLabsContracts3.V1.Dubbing.Resource.Speaker.SimilarVoices.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/dubbing/resource"
        \.dubbingId
        "speaker"
        \.speakerId
        "similar-voices"
    }
}
