import Coder_Macros
public import ElevenLabs_Types
public import ElevenLabs_Types_1
public import ElevenLabs_Types_3
public import ElevenLabs_Types_5
public import Form
public import Form_Macros
public import HTTP
public import HTTP_Router
public import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension ElevenLabsContracts3.V1.Studio {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Podcasts: Podcasts.Interface, Sendable {
        public protocol Interface {
            func create(
                _ headers: ElevenLabsContracts3.V1.Studio.Podcasts.Request.CreateHeaders,
                _ request: ElevenLabsContracts3.V1.Studio.Podcasts.Request.Create
            ) async throws(ElevenLabs.Failure) -> ElevenLabs.PodcastProjectResponseModel
        }
    }
}

extension ElevenLabsContracts3.V1.Studio.Podcasts: HTTP.Interface {}

extension ElevenLabsContracts3.V1.Studio.Podcasts.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/studio/podcasts"
        HTTP.Header.record(ElevenLabsContracts3.V1.Studio.Podcasts.Request.CreateHeaders.self)
        HTTP.Body.json(ElevenLabsContracts3.V1.Studio.Podcasts.Request.Create.self)
    }
}

extension ElevenLabsContracts3.V1.Studio.Podcasts {
    public enum Request {}
}

extension ElevenLabsContracts3.V1.Studio.Podcasts.Request {
    public struct CreateHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var safetyIdentifier: String?

        public init(safetyIdentifier: String? = nil) {
            self.safetyIdentifier = safetyIdentifier
        }
    }
}

extension ElevenLabsContracts3.V1.Studio.Podcasts.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var modelId: String
        public var mode: ElevenLabsContracts3.V1.Studio.Podcasts.Request.Create.Mode
        public var source: ElevenLabsContracts3.V1.Studio.Podcasts.Request.Create.Source
        public var qualityPreset: ElevenLabsContracts3.V1.Studio.Podcasts.Request.Create.QualityPreset?
        public var durationScale: ElevenLabsContracts3.V1.Studio.Podcasts.Request.Create.DurationScale?
        public var language: String?
        public var intro: String?
        public var outro: String?
        public var instructionsPrompt: String?
        public var highlights: [String]?
        public var callbackUrl: String?
        public var applyTextNormalization: ElevenLabsContracts3.V1.Studio.Podcasts.Request.Create.ApplyTextNormalization?

        public init(
            modelId: String,
            mode: ElevenLabsContracts3.V1.Studio.Podcasts.Request.Create.Mode,
            source: ElevenLabsContracts3.V1.Studio.Podcasts.Request.Create.Source,
            qualityPreset: ElevenLabsContracts3.V1.Studio.Podcasts.Request.Create.QualityPreset? = nil,
            durationScale: ElevenLabsContracts3.V1.Studio.Podcasts.Request.Create.DurationScale? = nil,
            language: String? = nil,
            intro: String? = nil,
            outro: String? = nil,
            instructionsPrompt: String? = nil,
            highlights: [String]? = nil,
            callbackUrl: String? = nil,
            applyTextNormalization: ElevenLabsContracts3.V1.Studio.Podcasts.Request.Create.ApplyTextNormalization? = nil
        ) {
            self.modelId = modelId
            self.mode = mode
            self.source = source
            self.qualityPreset = qualityPreset
            self.durationScale = durationScale
            self.language = language
            self.intro = intro
            self.outro = outro
            self.instructionsPrompt = instructionsPrompt
            self.highlights = highlights
            self.callbackUrl = callbackUrl
            self.applyTextNormalization = applyTextNormalization
        }
    }
}

extension ElevenLabsContracts3.V1.Studio.Podcasts.Request.CreateHeaders {
    public static var names: [String] { ["safety-identifier"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(safetyIdentifier: values.safetyIdentifier)
    }

    public var values: Values { .init(safetyIdentifier: safetyIdentifier) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension ElevenLabsContracts3.V1.Studio.Podcasts.Request.CreateHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("safety-identifier")
        public var safetyIdentifier: String?

        public init(safetyIdentifier: String? = nil) {
            self.safetyIdentifier = safetyIdentifier
        }
    }
}

extension ElevenLabsContracts3.V1.Studio.Podcasts.Request.Create.Mode {
    public static var coder: ElevenLabs.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["type"] == .string("conversation") { return .podcastConversationMode(try ElevenLabs.PodcastConversationMode.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("bulletin") { return .podcastBulletinMode(try ElevenLabs.PodcastBulletinMode.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .podcastConversationMode(let value): try ElevenLabs.PodcastConversationMode.coder.json(value)
                case .podcastBulletinMode(let value): try ElevenLabs.PodcastBulletinMode.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension ElevenLabsContracts3.V1.Studio.Podcasts.Request.Create.Source.List {
    public static var coder: ElevenLabs.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["type"] == .string("text") { return .podcastTextSource(try ElevenLabs.PodcastTextSource.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("url") { return .podcastUrlSource(try ElevenLabs.PodcastURLSource.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .podcastTextSource(let value): try ElevenLabs.PodcastTextSource.coder.json(value)
                case .podcastUrlSource(let value): try ElevenLabs.PodcastURLSource.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension ElevenLabsContracts3.V1.Studio.Podcasts.Request.Create.Source {
    public static var coder: ElevenLabs.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["type"] == .string("text") { return .podcastTextSource(try ElevenLabs.PodcastTextSource.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("url") { return .podcastUrlSource(try ElevenLabs.PodcastURLSource.coder.parse(json: json)) }
                if json.isArray { return .list(try JSON.Array(ElevenLabsContracts3.V1.Studio.Podcasts.Request.Create.Source.List.coder).parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .podcastTextSource(let value): try ElevenLabs.PodcastTextSource.coder.json(value)
                case .podcastUrlSource(let value): try ElevenLabs.PodcastURLSource.coder.json(value)
                case .list(let value): try JSON.Array(ElevenLabsContracts3.V1.Studio.Podcasts.Request.Create.Source.List.coder).json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension ElevenLabsContracts3.V1.Studio.Podcasts.Request.Create.Source {
    public enum List: Hashable, Sendable, JSON.Coded {
        indirect case podcastTextSource(ElevenLabs.PodcastTextSource)
        indirect case podcastUrlSource(ElevenLabs.PodcastURLSource)
        case other(JSON)
    }
}

extension ElevenLabsContracts3.V1.Studio.Podcasts.Request.Create.QualityPreset {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "standard": .standard
            case "high": .high
            case "ultra": .ultra
            case "ultra_lossless": .ultraLossless
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .standard: "standard"
        case .high: "high"
        case .ultra: "ultra"
        case .ultraLossless: "ultra_lossless"
        case .other(let value): value
        }
    }
}

extension ElevenLabsContracts3.V1.Studio.Podcasts.Request.Create.DurationScale {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "short": .short
            case "default": .`default`
            case "long": .long
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .short: "short"
        case .`default`: "default"
        case .long: "long"
        case .other(let value): value
        }
    }
}

extension ElevenLabsContracts3.V1.Studio.Podcasts.Request.Create.ApplyTextNormalization {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "auto": .auto
            case "on": .on
            case "off": .off
            case "apply_english": .applyEnglish
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .auto: "auto"
        case .on: "on"
        case .off: "off"
        case .applyEnglish: "apply_english"
        case .other(let value): value
        }
    }
}

extension ElevenLabsContracts3.V1.Studio.Podcasts.Request.Create {
    public enum Mode: Hashable, Sendable, JSON.Coded {
        indirect case podcastConversationMode(ElevenLabs.PodcastConversationMode)
        indirect case podcastBulletinMode(ElevenLabs.PodcastBulletinMode)
        case other(JSON)
    }
}

extension ElevenLabsContracts3.V1.Studio.Podcasts.Request.Create {
    public enum Source: Hashable, Sendable, JSON.Coded {
        indirect case podcastTextSource(ElevenLabs.PodcastTextSource)
        indirect case podcastUrlSource(ElevenLabs.PodcastURLSource)
        indirect case list([ElevenLabsContracts3.V1.Studio.Podcasts.Request.Create.Source.List])
        case other(JSON)
    }
}

extension ElevenLabsContracts3.V1.Studio.Podcasts.Request.Create {
    public enum QualityPreset: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case standard
        case high
        case ultra
        case ultraLossless
        case other(String)
    }
}

extension ElevenLabsContracts3.V1.Studio.Podcasts.Request.Create {
    public enum DurationScale: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case short
        case `default`
        case long
        case other(String)
    }
}

extension ElevenLabsContracts3.V1.Studio.Podcasts.Request.Create {
    public enum ApplyTextNormalization: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case auto
        case on
        case off
        case applyEnglish
        case other(String)
    }
}
