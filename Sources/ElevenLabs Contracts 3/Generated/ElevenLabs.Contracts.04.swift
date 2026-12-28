public import Byte
import Coder_Macros
public import ElevenLabs_Types
public import Form
public import Form_Macros
public import HTTP
public import HTTP_Router
public import HTTP_Router_Form
public import HTTP_Router_Interface
import HTTP_Router_JSON
public import HTTP_Router_Reply
public import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension ElevenLabsContracts3.V1 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct SoundGeneration: SoundGeneration.Interface, Sendable {
        public protocol Interface {
            func create(
                _ query: ElevenLabsContracts3.V1.SoundGeneration.Request.CreateQuery,
                _ request: ElevenLabsContracts3.V1.SoundGeneration.Request.Create
            ) async throws(ElevenLabs.Failure) -> HTTP.Reply.Message<ElevenLabsContracts3.V1.SoundGeneration.Reply.CreateHeaders, [Byte]>
        }
    }
}

extension ElevenLabsContracts3.V1.SoundGeneration: HTTP.Interface {}

extension ElevenLabsContracts3.V1.SoundGeneration.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/sound-generation"
        HTTP.Header.Exact<HTTP.Router.Request>(.accept, .init(unchecked: "audio/mpeg"))
        HTTP.Query.form(ElevenLabsContracts3.V1.SoundGeneration.Request.CreateQuery.self)
        HTTP.Body.json(ElevenLabsContracts3.V1.SoundGeneration.Request.Create.self)
    }

    public static var reply:
        HTTP.Reply.Answer<HTTP.Reply.Parts<HTTP.Header.Form<HTTP.Router.Response, ElevenLabsContracts3.V1.SoundGeneration.Reply.CreateHeaders>, HTTP.Reply.Octets>, ElevenLabs.Failure.Refusal>
    {
        .init(HTTP.Reply.Parts(HTTP.Header.reply(ElevenLabsContracts3.V1.SoundGeneration.Reply.CreateHeaders.self), HTTP.Reply.Octets(type: "audio", subtype: "mpeg")), or: ElevenLabs.Failure.refusal)
    }
}

extension ElevenLabsContracts3.V1.SoundGeneration {
    public enum Request {}
}

extension ElevenLabsContracts3.V1.SoundGeneration.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct CreateQuery: Hashable, Sendable, Form.Coded {
        public var outputFormat: String?
        public var enableLogging: Bool?

        public init(outputFormat: String? = nil, enableLogging: Bool? = nil) {
            self.outputFormat = outputFormat
            self.enableLogging = enableLogging
        }
    }
}

extension ElevenLabsContracts3.V1.SoundGeneration.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var text: String
        public var loop: Bool?
        public var durationSeconds: Double?
        public var promptInfluence: Double?
        public var modelId: ElevenLabsContracts3.V1.SoundGeneration.Request.Create.ModelId?

        public init(text: String, loop: Bool? = nil, durationSeconds: Double? = nil, promptInfluence: Double? = nil, modelId: ElevenLabsContracts3.V1.SoundGeneration.Request.Create.ModelId? = nil) {
            self.text = text
            self.loop = loop
            self.durationSeconds = durationSeconds
            self.promptInfluence = promptInfluence
            self.modelId = modelId
        }
    }
}

extension ElevenLabsContracts3.V1.SoundGeneration {
    public enum Reply {}
}

extension ElevenLabsContracts3.V1.SoundGeneration.Reply {
    public struct CreateHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var characterCost: String?

        public init(characterCost: String? = nil) {
            self.characterCost = characterCost
        }
    }
}

extension ElevenLabsContracts3.V1.SoundGeneration.Request.Create.ModelId {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "eleven_text_to_sound_v2": .elevenTextToSoundV2
            case "eleven_text_to_sound_v3": .elevenTextToSoundV3
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .elevenTextToSoundV2: "eleven_text_to_sound_v2"
        case .elevenTextToSoundV3: "eleven_text_to_sound_v3"
        case .other(let value): value
        }
    }
}

extension ElevenLabsContracts3.V1.SoundGeneration.Request.Create {
    public enum ModelId: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case elevenTextToSoundV2
        case elevenTextToSoundV3
        case other(String)
    }
}

extension ElevenLabsContracts3.V1.SoundGeneration.Reply.CreateHeaders {
    public static var names: [String] { ["character-cost"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(characterCost: values.characterCost)
    }

    public var values: Values { .init(characterCost: characterCost) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension ElevenLabsContracts3.V1.SoundGeneration.Reply.CreateHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("character-cost")
        public var characterCost: String?

        public init(characterCost: String? = nil) {
            self.characterCost = characterCost
        }
    }
}
