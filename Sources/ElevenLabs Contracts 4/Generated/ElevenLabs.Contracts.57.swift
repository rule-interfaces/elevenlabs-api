public import ElevenLabs_Types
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
import JSON

extension ElevenLabsContracts4.V1.Music {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Upload: Upload.Interface, Sendable {
        public protocol Interface {
            func create(_ request: ElevenLabsContracts4.V1.Music.Upload.Request.Create) async throws(ElevenLabs.Failure) -> ElevenLabs.MusicUploadResponse
        }
    }
}

extension ElevenLabsContracts4.V1.Music.Upload: HTTP.Interface {}

extension ElevenLabsContracts4.V1.Music.Upload.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/music/upload"
        HTTP.Body.multipart(ElevenLabsContracts4.V1.Music.Upload.Request.Create.self)
    }
}

extension ElevenLabsContracts4.V1.Music.Upload {
    public enum Request {}
}

extension ElevenLabsContracts4.V1.Music.Upload.Request {
    public struct Create: Hashable, Sendable, HTTP.Body.Multipart.Upload {
        public var file: HTTP.Body.Multipart.File
        public var extractCompositionPlan: ElevenLabsContracts4.V1.Music.Upload.Request.Create.Values.ExtractCompositionPlan?
        public var withTimestamps: Bool?
        public var withWaveformVisual: Bool?

        public init(
            file: HTTP.Body.Multipart.File,
            extractCompositionPlan: ElevenLabsContracts4.V1.Music.Upload.Request.Create.Values.ExtractCompositionPlan? = nil,
            withTimestamps: Bool? = nil,
            withWaveformVisual: Bool? = nil
        ) {
            self.file = file
            self.extractCompositionPlan = extractCompositionPlan
            self.withTimestamps = withTimestamps
            self.withWaveformVisual = withWaveformVisual
        }
    }
}

extension ElevenLabsContracts4.V1.Music.Upload.Request.Create.Values.ExtractCompositionPlan.Choice {
    public var description: String { rawValue }
}

extension ElevenLabsContracts4.V1.Music.Upload.Request.Create.Values.ExtractCompositionPlan {
    public static var fields: ElevenLabs.Choices<Self> {
        .init(
            read: { (node: Form.Node) throws(Form.Error) in
                if let value = ElevenLabs.read(Bool.fields, node) { return .flag(value) }
                if let value = ElevenLabs.read(ElevenLabsContracts4.V1.Music.Upload.Request.Create.Values.ExtractCompositionPlan.Choice.fields, node) { return .choice(value) }
                if case .value(let text) = node { return .other(text) }
                throw .shape(path: [], expected: "one of 2 forms")
            },
            write: { (value: Self, node: inout Form.Node) throws(Form.Error) in
                switch value {
                case .flag(let value): try Bool.fields.serialize(value, into: &node)
                case .choice(let value): try ElevenLabsContracts4.V1.Music.Upload.Request.Create.Values.ExtractCompositionPlan.Choice.fields.serialize(value, into: &node)
                case .other(let value): node = .value(value)
                }
            }
        )
    }
}

extension ElevenLabsContracts4.V1.Music.Upload.Request.Create.Values.ExtractCompositionPlan {
    public enum Choice: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case musicV1 = "music_v1"
        case musicV2 = "music_v2"
        case musicV25 = "music_v2_5"
    }
}

extension ElevenLabsContracts4.V1.Music.Upload.Request.Create.Values {
    public indirect enum ExtractCompositionPlan: Hashable, Sendable, Form.Coded {
        case flag(Bool)
        case choice(ElevenLabsContracts4.V1.Music.Upload.Request.Create.Values.ExtractCompositionPlan.Choice)
        case other(String)
    }
}

extension ElevenLabsContracts4.V1.Music.Upload.Request.Create {
    public init?(values: Values, files: [String: [HTTP.Body.Multipart.File]]) {
        guard let file = files["file"]?.first else { return nil }
        self.init(file: file, extractCompositionPlan: values.extractCompositionPlan, withTimestamps: values.withTimestamps, withWaveformVisual: values.withWaveformVisual)
    }

    public var values: Values { .init(extractCompositionPlan: extractCompositionPlan, withTimestamps: withTimestamps, withWaveformVisual: withWaveformVisual) }

    public var files: [String: [HTTP.Body.Multipart.File]] {
        var parts: [String: [HTTP.Body.Multipart.File]] = [:]
        parts["file"] = [file]
        return parts
    }
}

extension ElevenLabsContracts4.V1.Music.Upload.Request.Create {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        public var extractCompositionPlan: ElevenLabsContracts4.V1.Music.Upload.Request.Create.Values.ExtractCompositionPlan?
        public var withTimestamps: Bool?
        public var withWaveformVisual: Bool?

        public init(extractCompositionPlan: ElevenLabsContracts4.V1.Music.Upload.Request.Create.Values.ExtractCompositionPlan? = nil, withTimestamps: Bool? = nil, withWaveformVisual: Bool? = nil) {
            self.extractCompositionPlan = extractCompositionPlan
            self.withTimestamps = withTimestamps
            self.withWaveformVisual = withWaveformVisual
        }
    }
}
