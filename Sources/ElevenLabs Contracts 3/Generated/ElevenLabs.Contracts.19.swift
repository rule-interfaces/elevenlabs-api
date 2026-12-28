public import ElevenLabs_Types
public import ElevenLabs_Types_2
public import Form
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
import JSON

extension ElevenLabsContracts3.V1.Voices.Pvc.Samples {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Audio: Audio.Interface, Sendable {
        public protocol Interface {
            func get(
                voiceId: String,
                sampleId: String,
                _ query: ElevenLabsContracts3.V1.Voices.Pvc.Samples.Audio.Request.GetQuery
            ) async throws(ElevenLabs.Failure) -> ElevenLabs.VoiceSamplePreviewResponseModel
        }
    }
}

extension ElevenLabsContracts3.V1.Voices.Pvc.Samples.Audio: HTTP.Interface {}

extension ElevenLabsContracts3.V1.Voices.Pvc.Samples.Audio.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/voices/pvc"
        \.voiceId
        "samples"
        \.sampleId
        "audio"
        HTTP.Query.form(ElevenLabsContracts3.V1.Voices.Pvc.Samples.Audio.Request.GetQuery.self)
    }
}

extension ElevenLabsContracts3.V1.Voices.Pvc.Samples.Audio {
    public enum Request {}
}

extension ElevenLabsContracts3.V1.Voices.Pvc.Samples.Audio.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var removeBackgroundNoise: Bool?

        public init(removeBackgroundNoise: Bool? = nil) {
            self.removeBackgroundNoise = removeBackgroundNoise
        }
    }
}
