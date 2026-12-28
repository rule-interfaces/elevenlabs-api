public import ElevenLabs_Types
public import ElevenLabs_Types_5
public import Form
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension ElevenLabsContracts4.V1.Music {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Plan: Plan.Interface, Sendable {
        public protocol Interface {
            func create(
                _ query: ElevenLabsContracts4.V1.Music.Plan.Request.CreateQuery,
                _ request: ElevenLabsContracts4.V1.Music.Plan.Request.Create
            ) async throws(ElevenLabs.Failure) -> ElevenLabsContracts4.V1.Music.Plan.Reply.Create
        }
    }
}

extension ElevenLabsContracts4.V1.Music.Plan: HTTP.Interface {}

extension ElevenLabsContracts4.V1.Music.Plan.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/music/plan"
        HTTP.Query.form(ElevenLabsContracts4.V1.Music.Plan.Request.CreateQuery.self)
        HTTP.Body.json(ElevenLabsContracts4.V1.Music.Plan.Request.Create.self)
    }
}

extension ElevenLabsContracts4.V1.Music.Plan {
    public enum Request {}
}

extension ElevenLabsContracts4.V1.Music.Plan.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct CreateQuery: Hashable, Sendable, Form.Coded {
        public var enableLogging: Bool?

        public init(enableLogging: Bool? = nil) {
            self.enableLogging = enableLogging
        }
    }
}

extension ElevenLabsContracts4.V1.Music.Plan.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var prompt: String
        public var musicLengthMs: Int64?
        public var sourceCompositionPlan: ElevenLabsContracts4.V1.Music.Plan.Request.Create.SourceCompositionPlan?
        public var modelId: ElevenLabsContracts4.V1.Music.Plan.Request.Create.ModelId?

        public init(
            prompt: String,
            musicLengthMs: Int64? = nil,
            sourceCompositionPlan: ElevenLabsContracts4.V1.Music.Plan.Request.Create.SourceCompositionPlan? = nil,
            modelId: ElevenLabsContracts4.V1.Music.Plan.Request.Create.ModelId? = nil
        ) {
            self.prompt = prompt
            self.musicLengthMs = musicLengthMs
            self.sourceCompositionPlan = sourceCompositionPlan
            self.modelId = modelId
        }
    }
}

extension ElevenLabsContracts4.V1.Music.Plan {
    public enum Reply {}
}

extension ElevenLabsContracts4.V1.Music.Plan.Reply {
    public enum Create: Hashable, Sendable, JSON.Coded {
        indirect case musicPrompt(ElevenLabs.MusicPrompt)
        indirect case compositionPlan(ElevenLabs.CompositionPlan)
        case other(JSON)
    }
}

extension ElevenLabsContracts4.V1.Music.Plan.Request.Create.SourceCompositionPlan {
    public static var coder: ElevenLabs.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && ElevenLabs.has(json, ["positive_global_styles", "negative_global_styles", "sections"]) { return .musicPrompt(try ElevenLabs.MusicPrompt.coder.parse(json: json)) }
                if json.isObject && ElevenLabs.has(json, ["chunks"]) { return .compositionPlan(try ElevenLabs.CompositionPlan.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .musicPrompt(let value): try ElevenLabs.MusicPrompt.coder.json(value)
                case .compositionPlan(let value): try ElevenLabs.CompositionPlan.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension ElevenLabsContracts4.V1.Music.Plan.Request.Create.ModelId {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "music_v1": .musicV1
            case "music_v2": .musicV2
            case "music_v2_5": .musicV25
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .musicV1: "music_v1"
        case .musicV2: "music_v2"
        case .musicV25: "music_v2_5"
        case .other(let value): value
        }
    }
}

extension ElevenLabsContracts4.V1.Music.Plan.Request.Create {
    public enum SourceCompositionPlan: Hashable, Sendable, JSON.Coded {
        indirect case musicPrompt(ElevenLabs.MusicPrompt)
        indirect case compositionPlan(ElevenLabs.CompositionPlan)
        case other(JSON)
    }
}

extension ElevenLabsContracts4.V1.Music.Plan.Request.Create {
    public enum ModelId: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case musicV1
        case musicV2
        case musicV25
        case other(String)
    }
}

extension ElevenLabsContracts4.V1.Music.Plan.Reply.Create {
    public static var coder: ElevenLabs.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && ElevenLabs.has(json, ["positive_global_styles", "negative_global_styles", "sections"]) { return .musicPrompt(try ElevenLabs.MusicPrompt.coder.parse(json: json)) }
                if json.isObject && ElevenLabs.has(json, ["chunks"]) { return .compositionPlan(try ElevenLabs.CompositionPlan.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .musicPrompt(let value): try ElevenLabs.MusicPrompt.coder.json(value)
                case .compositionPlan(let value): try ElevenLabs.CompositionPlan.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
