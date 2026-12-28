public import ElevenLabs_Types
public import ElevenLabs_Types_2
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
import JSON

extension ElevenLabsContracts3.V1.Voices.Pvc.Samples {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Waveform: Waveform.Interface, Sendable {
        public protocol Interface {
            func get(voiceId: String, sampleId: String) async throws(ElevenLabs.Failure) -> ElevenLabs.VoiceSampleVisualWaveformResponseModel
        }
    }
}

extension ElevenLabsContracts3.V1.Voices.Pvc.Samples.Waveform: HTTP.Interface {}

extension ElevenLabsContracts3.V1.Voices.Pvc.Samples.Waveform.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/voices/pvc"
        \.voiceId
        "samples"
        \.sampleId
        "waveform"
    }
}
