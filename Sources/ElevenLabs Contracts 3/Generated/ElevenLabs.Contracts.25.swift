public import ElevenLabs_Types
public import ElevenLabs_Types_1
public import ElevenLabs_Types_2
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

extension ElevenLabsContracts3.V1.Voices {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Pvc: Pvc.Interface, Sendable {
        public protocol Interface {
            var samples: ElevenLabsContracts3.V1.Voices.Pvc.Samples { get }
            var captcha: ElevenLabsContracts3.V1.Voices.Pvc.Captcha { get }
            func create(_ request: ElevenLabsContracts3.V1.Voices.Pvc.Request.Create) async throws(ElevenLabs.Failure) -> ElevenLabs.AddVoiceResponseModel
            func update(voiceId: String, _ request: ElevenLabsContracts3.V1.Voices.Pvc.Request.Update) async throws(ElevenLabs.Failure) -> ElevenLabs.AddVoiceResponseModel
            func train(voiceId: String, _ request: ElevenLabsContracts3.V1.Voices.Pvc.Request.Train) async throws(ElevenLabs.Failure) -> ElevenLabs.StartPVCVoiceTrainingResponseModel
            func verification(
                voiceId: String,
                _ request: ElevenLabsContracts3.V1.Voices.Pvc.Request.Verification
            ) async throws(ElevenLabs.Failure) -> ElevenLabs.RequestPVCManualVerificationResponseModel
        }
    }
}

extension ElevenLabsContracts3.V1.Voices.Pvc: HTTP.Interface {}

extension ElevenLabsContracts3.V1.Voices.Pvc.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/voices/pvc"
        HTTP.Body.json(ElevenLabsContracts3.V1.Voices.Pvc.Request.Create.self)
    }
}

extension ElevenLabsContracts3.V1.Voices.Pvc.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/voices/pvc"
        \.voiceId
        HTTP.Body.json(ElevenLabsContracts3.V1.Voices.Pvc.Request.Update.self)
    }
}

extension ElevenLabsContracts3.V1.Voices.Pvc.Train: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/voices/pvc"
        \.voiceId
        "train"
        HTTP.Body.json(ElevenLabsContracts3.V1.Voices.Pvc.Request.Train.self)
    }
}

extension ElevenLabsContracts3.V1.Voices.Pvc.Verification: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/voices/pvc"
        \.voiceId
        "verification"
        HTTP.Body.multipart(ElevenLabsContracts3.V1.Voices.Pvc.Request.Verification.self)
    }
}

extension ElevenLabsContracts3.V1.Voices.Pvc {
    public enum Request {}
}

extension ElevenLabsContracts3.V1.Voices.Pvc.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var name: String
        public var language: String
        public var description: String?
        public var labels: [String: String]?

        public init(name: String, language: String, description: String? = nil, labels: [String: String]? = nil) {
            self.name = name
            self.language = language
            self.description = description
            self.labels = labels
        }
    }
}

extension ElevenLabsContracts3.V1.Voices.Pvc.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var name: String?
        public var language: String?
        public var description: String?
        public var labels: [String: String]?

        public init(name: String? = nil, language: String? = nil, description: String? = nil, labels: [String: String]? = nil) {
            self.name = name
            self.language = language
            self.description = description
            self.labels = labels
        }
    }
}

extension ElevenLabsContracts3.V1.Voices.Pvc.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Train: Hashable, Sendable, JSON.Coded {
        public var modelId: String?

        public init(modelId: String? = nil) {
            self.modelId = modelId
        }
    }
}

extension ElevenLabsContracts3.V1.Voices.Pvc.Request {
    public struct Verification: Hashable, Sendable, HTTP.Body.Multipart.Upload {
        public var filesValue: [HTTP.Body.Multipart.File]
        public var extraText: String?

        public init(filesValue: [HTTP.Body.Multipart.File] = [], extraText: String? = nil) {
            self.filesValue = filesValue
            self.extraText = extraText
        }
    }
}

extension ElevenLabsContracts3.V1.Voices.Pvc.Request.Verification {
    public init?(values: Values, files: [String: [HTTP.Body.Multipart.File]]) {
        self.init(filesValue: files["files"] ?? [], extraText: values.extraText)
    }

    public var values: Values { .init(extraText: extraText) }

    public var files: [String: [HTTP.Body.Multipart.File]] {
        var parts: [String: [HTTP.Body.Multipart.File]] = [:]
        if !filesValue.isEmpty { parts["files"] = filesValue }
        return parts
    }
}

extension ElevenLabsContracts3.V1.Voices.Pvc.Request.Verification {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        public var extraText: String?

        public init(extraText: String? = nil) {
            self.extraText = extraText
        }
    }
}
