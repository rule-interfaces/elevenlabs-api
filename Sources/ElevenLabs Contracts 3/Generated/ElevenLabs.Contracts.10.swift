public import Byte
public import ElevenLabs_Types
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_Reply
import IETF_RFC_9110
public import Interface

extension ElevenLabsContracts3.V1.Voices.Samples {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Audio: Audio.Interface, Sendable {
        public protocol Interface {
            func get(voiceId: String, sampleId: String) async throws(ElevenLabs.Failure) -> [Byte]
        }
    }
}

extension ElevenLabsContracts3.V1.Voices.Samples.Audio: HTTP.Interface {}

extension ElevenLabsContracts3.V1.Voices.Samples.Audio.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/voices"
        \.voiceId
        "samples"
        \.sampleId
        "audio"
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.Octets, ElevenLabs.Failure.Refusal> {
        .init(HTTP.Reply.Octets(), or: ElevenLabs.Failure.refusal)
    }
}
