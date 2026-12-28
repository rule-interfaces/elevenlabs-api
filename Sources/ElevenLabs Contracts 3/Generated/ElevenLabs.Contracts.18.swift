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
    public struct Add: Add.Interface, Sendable {
        public protocol Interface {
            func create(_ request: ElevenLabsContracts3.V1.Voices.Add.Request.Create) async throws(ElevenLabs.Failure) -> ElevenLabs.AddVoiceIVCResponseModel
            func share(publicUserId: String, voiceId: String, _ request: ElevenLabsContracts3.V1.Voices.Add.Request.Share) async throws(ElevenLabs.Failure) -> ElevenLabs.AddVoiceResponseModel
        }
    }
}

extension ElevenLabsContracts3.V1.Voices.Add: HTTP.Interface {}

extension ElevenLabsContracts3.V1.Voices.Add.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/voices/add"
        HTTP.Body.multipart(ElevenLabsContracts3.V1.Voices.Add.Request.Create.self)
    }
}

extension ElevenLabsContracts3.V1.Voices.Add.Share: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/voices/add"
        \.publicUserId
        \.voiceId
        HTTP.Body.json(ElevenLabsContracts3.V1.Voices.Add.Request.Share.self)
    }
}

extension ElevenLabsContracts3.V1.Voices.Add {
    public enum Request {}
}

extension ElevenLabsContracts3.V1.Voices.Add.Request {
    public struct Create: Hashable, Sendable, HTTP.Body.Multipart.Upload {
        public var name: String
        public var filesValue: [HTTP.Body.Multipart.File]
        public var removeBackgroundNoise: Bool?
        public var description: String?
        public var labels: ElevenLabsContracts3.V1.Voices.Add.Request.Create.Values.Labels?

        public init(
            name: String,
            filesValue: [HTTP.Body.Multipart.File] = [],
            removeBackgroundNoise: Bool? = nil,
            description: String? = nil,
            labels: ElevenLabsContracts3.V1.Voices.Add.Request.Create.Values.Labels? = nil
        ) {
            self.name = name
            self.filesValue = filesValue
            self.removeBackgroundNoise = removeBackgroundNoise
            self.description = description
            self.labels = labels
        }
    }
}

extension ElevenLabsContracts3.V1.Voices.Add.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Share: Hashable, Sendable, JSON.Coded {
        public var newName: String
        public var bookmarked: Bool?

        public init(newName: String, bookmarked: Bool? = nil) {
            self.newName = newName
            self.bookmarked = bookmarked
        }
    }
}

extension ElevenLabsContracts3.V1.Voices.Add.Request.Create.Values.Labels {
    public static var fields: ElevenLabs.Choices<Self> {
        .init(
            read: { (node: Form.Node) throws(Form.Error) in
                if let value = ElevenLabs.read(Form.Dictionary(String.fields), node) { return .object(value) }
                if let value = ElevenLabs.read(String.fields, node) { return .text(value) }
                throw .shape(path: [], expected: "one of 2 forms")
            },
            write: { (value: Self, node: inout Form.Node) throws(Form.Error) in
                switch value {
                case .object(let value): try Form.Dictionary(String.fields).serialize(value, into: &node)
                case .text(let value): try String.fields.serialize(value, into: &node)
                }
            }
        )
    }
}

extension ElevenLabsContracts3.V1.Voices.Add.Request.Create.Values {
    public indirect enum Labels: Hashable, Sendable, Form.Coded {
        case object([String: String])
        case text(String)
    }
}

extension ElevenLabsContracts3.V1.Voices.Add.Request.Create {
    public init?(values: Values, files: [String: [HTTP.Body.Multipart.File]]) {
        self.init(name: values.name, filesValue: files["files"] ?? [], removeBackgroundNoise: values.removeBackgroundNoise, description: values.description, labels: values.labels)
    }

    public var values: Values { .init(name: name, removeBackgroundNoise: removeBackgroundNoise, description: description, labels: labels) }

    public var files: [String: [HTTP.Body.Multipart.File]] {
        var parts: [String: [HTTP.Body.Multipart.File]] = [:]
        if !filesValue.isEmpty { parts["files"] = filesValue }
        return parts
    }
}

extension ElevenLabsContracts3.V1.Voices.Add.Request.Create {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        public var name: String
        public var removeBackgroundNoise: Bool?
        public var description: String?
        public var labels: ElevenLabsContracts3.V1.Voices.Add.Request.Create.Values.Labels?

        public init(name: String, removeBackgroundNoise: Bool? = nil, description: String? = nil, labels: ElevenLabsContracts3.V1.Voices.Add.Request.Create.Values.Labels? = nil) {
            self.name = name
            self.removeBackgroundNoise = removeBackgroundNoise
            self.description = description
            self.labels = labels
        }
    }
}
