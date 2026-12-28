public import ElevenLabs_Types
public import ElevenLabs_Types_1
public import ElevenLabs_Types_2
public import ElevenLabs_Types_6
public import Form
public import Form_Macros
public import HTTP
public import HTTP_Router
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import HTTP_Router_Multipart
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension ElevenLabsContracts3.V1 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Voices: Voices.Interface, Sendable {
        public protocol Interface {
            var samples: ElevenLabsContracts3.V1.Voices.Samples { get }
            var collections: ElevenLabsContracts3.V1.Voices.Collections { get }
            var settings: ElevenLabsContracts3.V1.Voices.Settings { get }
            var accents: ElevenLabsContracts3.V1.Voices.Accents { get }
            var add: ElevenLabsContracts3.V1.Voices.Add { get }
            var pvc: ElevenLabsContracts3.V1.Voices.Pvc { get }
            func list(_ query: ElevenLabsContracts3.V1.Voices.Request.ListQuery) async throws(ElevenLabs.Failure) -> ElevenLabs.GetVoicesResponseModel
            func get(voiceId: String, _ query: ElevenLabsContracts3.V1.Voices.Request.GetQuery) async throws(ElevenLabs.Failure) -> ElevenLabs.VoiceResponseModel
            func delete(voiceId: String) async throws(ElevenLabs.Failure) -> ElevenLabs.DeleteVoiceResponseModel
            func edit(voiceId: String, _ request: ElevenLabsContracts3.V1.Voices.Request.Edit) async throws(ElevenLabs.Failure) -> ElevenLabs.EditVoiceResponseModel
            func replicateToIsolatedEnvironment(
                voiceId: String,
                _ request: ElevenLabsContracts3.V1.Voices.Request.ReplicateToIsolatedEnvironment
            ) async throws(ElevenLabs.Failure) -> ElevenLabs.ReplicateVoiceToIsolatedEnvironmentResponseModel
        }
    }
}

extension ElevenLabsContracts3.V1.Voices: HTTP.Interface {}

extension ElevenLabsContracts3.V1.Voices.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/voices"
        HTTP.Query.form(ElevenLabsContracts3.V1.Voices.Request.ListQuery.self)
    }
}

extension ElevenLabsContracts3.V1.Voices.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        HTTP.Segments.Except("v1/voices/accents", "v1/voices/collections")
        "v1/voices"
        \.voiceId
        HTTP.Query.form(ElevenLabsContracts3.V1.Voices.Request.GetQuery.self)
    }
}

extension ElevenLabsContracts3.V1.Voices.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "v1/voices"
        \.voiceId
    }
}

extension ElevenLabsContracts3.V1.Voices.Edit: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        HTTP.Segments.Except("v1/voices/pvc/{}")
        "v1/voices"
        \.voiceId
        "edit"
        HTTP.Body.multipart(ElevenLabsContracts3.V1.Voices.Request.Edit.self)
    }
}

extension ElevenLabsContracts3.V1.Voices.ReplicateToIsolatedEnvironment: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        HTTP.Segments.Except("v1/voices/pvc/{}")
        "v1/voices"
        \.voiceId
        "replicate-to-isolated-environment"
        HTTP.Body.json(ElevenLabsContracts3.V1.Voices.Request.ReplicateToIsolatedEnvironment.self)
    }
}

extension ElevenLabsContracts3.V1.Voices {
    public enum Request {}
}

extension ElevenLabsContracts3.V1.Voices.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var showLegacy: Bool?

        public init(showLegacy: Bool? = nil) {
            self.showLegacy = showLegacy
        }
    }
}

extension ElevenLabsContracts3.V1.Voices.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var withSettings: Bool?

        public init(withSettings: Bool? = nil) {
            self.withSettings = withSettings
        }
    }
}

extension ElevenLabsContracts3.V1.Voices.Request {
    public struct Edit: Hashable, Sendable, HTTP.Body.Multipart.Upload {
        public var name: String
        public var filesValue: [HTTP.Body.Multipart.File]
        public var removeBackgroundNoise: Bool?
        public var description: String?
        public var labels: ElevenLabsContracts3.V1.Voices.Request.Edit.Values.Labels?
        public var moderateMetadata: Bool?

        public init(
            name: String,
            filesValue: [HTTP.Body.Multipart.File] = [],
            removeBackgroundNoise: Bool? = nil,
            description: String? = nil,
            labels: ElevenLabsContracts3.V1.Voices.Request.Edit.Values.Labels? = nil,
            moderateMetadata: Bool? = nil
        ) {
            self.name = name
            self.filesValue = filesValue
            self.removeBackgroundNoise = removeBackgroundNoise
            self.description = description
            self.labels = labels
            self.moderateMetadata = moderateMetadata
        }
    }
}

extension ElevenLabsContracts3.V1.Voices.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ReplicateToIsolatedEnvironment: Hashable, Sendable, JSON.Coded {
        public var targetWorkspaceId: String
        public var preserveVoiceId: Bool?

        public init(targetWorkspaceId: String, preserveVoiceId: Bool? = nil) {
            self.targetWorkspaceId = targetWorkspaceId
            self.preserveVoiceId = preserveVoiceId
        }
    }
}

extension ElevenLabsContracts3.V1.Voices.Request.Edit.Values.Labels {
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

extension ElevenLabsContracts3.V1.Voices.Request.Edit.Values {
    public indirect enum Labels: Hashable, Sendable, Form.Coded {
        case object([String: String])
        case text(String)
    }
}

extension ElevenLabsContracts3.V1.Voices.Request.Edit {
    public init?(values: Values, files: [String: [HTTP.Body.Multipart.File]]) {
        self.init(
            name: values.name,
            filesValue: files["files"] ?? [],
            removeBackgroundNoise: values.removeBackgroundNoise,
            description: values.description,
            labels: values.labels,
            moderateMetadata: values.moderateMetadata
        )
    }

    public var values: Values { .init(name: name, removeBackgroundNoise: removeBackgroundNoise, description: description, labels: labels, moderateMetadata: moderateMetadata) }

    public var files: [String: [HTTP.Body.Multipart.File]] {
        var parts: [String: [HTTP.Body.Multipart.File]] = [:]
        if !filesValue.isEmpty { parts["files"] = filesValue }
        return parts
    }
}

extension ElevenLabsContracts3.V1.Voices.Request.Edit {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        public var name: String
        public var removeBackgroundNoise: Bool?
        public var description: String?
        public var labels: ElevenLabsContracts3.V1.Voices.Request.Edit.Values.Labels?
        public var moderateMetadata: Bool?

        public init(
            name: String,
            removeBackgroundNoise: Bool? = nil,
            description: String? = nil,
            labels: ElevenLabsContracts3.V1.Voices.Request.Edit.Values.Labels? = nil,
            moderateMetadata: Bool? = nil
        ) {
            self.name = name
            self.removeBackgroundNoise = removeBackgroundNoise
            self.description = description
            self.labels = labels
            self.moderateMetadata = moderateMetadata
        }
    }
}
