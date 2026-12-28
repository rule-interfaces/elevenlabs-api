public import ElevenLabs_Types
public import ElevenLabs_Types_1
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
import JSON

extension ElevenLabsContracts3.V1.Voices {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Samples: Samples.Interface, Sendable {
        public protocol Interface {
            var audio: ElevenLabsContracts3.V1.Voices.Samples.Audio { get }
            func delete(voiceId: String, sampleId: String) async throws(ElevenLabs.Failure) -> ElevenLabs.DeleteSampleResponseModel
        }
    }
}

extension ElevenLabsContracts3.V1.Voices.Samples: HTTP.Interface {}

extension ElevenLabsContracts3.V1.Voices.Samples.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "v1/voices"
        \.voiceId
        "samples"
        \.sampleId
    }
}
