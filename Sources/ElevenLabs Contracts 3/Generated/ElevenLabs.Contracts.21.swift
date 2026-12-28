public import ElevenLabs_Types
public import ElevenLabs_Types_2
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
import JSON

extension ElevenLabsContracts3.V1.Voices.Pvc.Samples.Speakers {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Audio: Audio.Interface, Sendable {
        public protocol Interface {
            func get(voiceId: String, sampleId: String, speakerId: String) async throws(ElevenLabs.Failure) -> ElevenLabs.SpeakerAudioResponseModel
        }
    }
}

extension ElevenLabsContracts3.V1.Voices.Pvc.Samples.Speakers.Audio: HTTP.Interface {}

extension ElevenLabsContracts3.V1.Voices.Pvc.Samples.Speakers.Audio.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/voices/pvc"
        \.voiceId
        "samples"
        \.sampleId
        "speakers"
        \.speakerId
        "audio"
    }
}
