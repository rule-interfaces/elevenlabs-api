public import ElevenLabs_Types
public import ElevenLabs_Types_1
public import ElevenLabs_Types_2
public import ElevenLabs_Types_5
public import Form
public import Form_Macros
public import HTTP
public import HTTP_Router
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import HTTP_Router_Multipart
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension ElevenLabsContracts3.V1.Voices.Pvc {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Samples: Samples.Interface, Sendable {
        public protocol Interface {
            var audio: ElevenLabsContracts3.V1.Voices.Pvc.Samples.Audio { get }
            var waveform: ElevenLabsContracts3.V1.Voices.Pvc.Samples.Waveform { get }
            var speakers: ElevenLabsContracts3.V1.Voices.Pvc.Samples.Speakers { get }
            func create(voiceId: String, _ request: ElevenLabsContracts3.V1.Voices.Pvc.Samples.Request.Create) async throws(ElevenLabs.Failure) -> [ElevenLabs.SampleResponseModel]
            func update(voiceId: String, sampleId: String, _ request: ElevenLabsContracts3.V1.Voices.Pvc.Samples.Request.Update) async throws(ElevenLabs.Failure) -> ElevenLabs.AddVoiceResponseModel
            func delete(voiceId: String, sampleId: String) async throws(ElevenLabs.Failure) -> ElevenLabs.DeleteVoiceSampleResponseModel
            func separateSpeakers(voiceId: String, sampleId: String) async throws(ElevenLabs.Failure) -> ElevenLabs.StartSpeakerSeparationResponseModel
        }
    }
}

extension ElevenLabsContracts3.V1.Voices.Pvc.Samples: HTTP.Interface {}

extension ElevenLabsContracts3.V1.Voices.Pvc.Samples.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/voices/pvc"
        \.voiceId
        "samples"
        HTTP.Body.multipart(ElevenLabsContracts3.V1.Voices.Pvc.Samples.Request.Create.self)
    }
}

extension ElevenLabsContracts3.V1.Voices.Pvc.Samples.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/voices/pvc"
        \.voiceId
        "samples"
        \.sampleId
        HTTP.Body.json(ElevenLabsContracts3.V1.Voices.Pvc.Samples.Request.Update.self)
    }
}

extension ElevenLabsContracts3.V1.Voices.Pvc.Samples.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "v1/voices/pvc"
        \.voiceId
        "samples"
        \.sampleId
    }
}

extension ElevenLabsContracts3.V1.Voices.Pvc.Samples.SeparateSpeakers: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/voices/pvc"
        \.voiceId
        "samples"
        \.sampleId
        "separate-speakers"
    }
}

extension ElevenLabsContracts3.V1.Voices.Pvc.Samples {
    public enum Request {}
}

extension ElevenLabsContracts3.V1.Voices.Pvc.Samples.Request {
    public struct Create: Hashable, Sendable, HTTP.Body.Multipart.Upload {
        public var filesValue: [HTTP.Body.Multipart.File]
        public var removeBackgroundNoise: Bool?

        public init(filesValue: [HTTP.Body.Multipart.File] = [], removeBackgroundNoise: Bool? = nil) {
            self.filesValue = filesValue
            self.removeBackgroundNoise = removeBackgroundNoise
        }
    }
}

extension ElevenLabsContracts3.V1.Voices.Pvc.Samples.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var removeBackgroundNoise: Bool?
        public var selectedSpeakerIds: [String]?
        public var trimStartTime: Int64?
        public var trimEndTime: Int64?
        public var fileName: String?

        public init(removeBackgroundNoise: Bool? = nil, selectedSpeakerIds: [String]? = nil, trimStartTime: Int64? = nil, trimEndTime: Int64? = nil, fileName: String? = nil) {
            self.removeBackgroundNoise = removeBackgroundNoise
            self.selectedSpeakerIds = selectedSpeakerIds
            self.trimStartTime = trimStartTime
            self.trimEndTime = trimEndTime
            self.fileName = fileName
        }
    }
}

extension ElevenLabsContracts3.V1.Voices.Pvc.Samples.Request.Create {
    public init?(values: Values, files: [String: [HTTP.Body.Multipart.File]]) {
        self.init(filesValue: files["files"] ?? [], removeBackgroundNoise: values.removeBackgroundNoise)
    }

    public var values: Values { .init(removeBackgroundNoise: removeBackgroundNoise) }

    public var files: [String: [HTTP.Body.Multipart.File]] {
        var parts: [String: [HTTP.Body.Multipart.File]] = [:]
        if !filesValue.isEmpty { parts["files"] = filesValue }
        return parts
    }
}

extension ElevenLabsContracts3.V1.Voices.Pvc.Samples.Request.Create {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        public var removeBackgroundNoise: Bool?

        public init(removeBackgroundNoise: Bool? = nil) {
            self.removeBackgroundNoise = removeBackgroundNoise
        }
    }
}
