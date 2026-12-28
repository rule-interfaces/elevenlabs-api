public import Byte
public import ElevenLabs_Types
public import ElevenLabs_Types_1
public import ElevenLabs_Types_2
public import Form
public import Form_Macros
public import HTTP
import HTTP_Router
import HTTP_Router_Form
public import HTTP_Router_Interface
import HTTP_Router_JSON
public import HTTP_Router_Reply
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension ElevenLabsContracts3.V1 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct TextToDialogue: TextToDialogue.Interface, Sendable {
        public protocol Interface {
            var stream: ElevenLabsContracts3.V1.TextToDialogue.Stream { get }
            var withTimestamps: ElevenLabsContracts3.V1.TextToDialogue.WithTimestamps { get }
            func create(
                _ query: ElevenLabsContracts3.V1.TextToDialogue.Request.CreateQuery,
                _ request: ElevenLabsContracts3.V1.TextToDialogue.Request.Create
            ) async throws(ElevenLabs.Failure) -> [Byte]
        }
    }
}

extension ElevenLabsContracts3.V1.TextToDialogue: HTTP.Interface {}

extension ElevenLabsContracts3.V1.TextToDialogue.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/text-to-dialogue"
        HTTP.Header.Exact<HTTP.Router.Request>(.accept, .init(unchecked: "audio/mpeg"))
        HTTP.Query.form(ElevenLabsContracts3.V1.TextToDialogue.Request.CreateQuery.self)
        HTTP.Body.json(ElevenLabsContracts3.V1.TextToDialogue.Request.Create.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.Octets, ElevenLabs.Failure.Refusal> {
        .init(HTTP.Reply.Octets(type: "audio", subtype: "mpeg"), or: ElevenLabs.Failure.refusal)
    }
}

extension ElevenLabsContracts3.V1.TextToDialogue {
    public enum Request {}
}

extension ElevenLabsContracts3.V1.TextToDialogue.Request {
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

extension ElevenLabsContracts3.V1.TextToDialogue.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var inputs: [ElevenLabs.DialogueInput]
        public var modelId: String?
        public var languageCode: String?
        public var settings: ElevenLabs.ToDialogueSettingsResponseModel?
        public var previousText: String?
        public var futureText: String?
        public var pronunciationDictionaryLocators: [ElevenLabs.PronunciationDictionaryVersionLocatorRequestModel]?
        public var seed: Int64?
        public var applyTextNormalization: ElevenLabsContracts3.V1.TextToDialogue.Request.Create.ApplyTextNormalization?
        public var usePvcAsIvc: Bool?
        public var previousRequestIds: [String]?
        public var nextRequestIds: [String]?
        public var audioEffects: ElevenLabs.EffectsSpecInput?

        public init(
            inputs: [ElevenLabs.DialogueInput],
            modelId: String? = nil,
            languageCode: String? = nil,
            settings: ElevenLabs.ToDialogueSettingsResponseModel? = nil,
            previousText: String? = nil,
            futureText: String? = nil,
            pronunciationDictionaryLocators: [ElevenLabs.PronunciationDictionaryVersionLocatorRequestModel]? = nil,
            seed: Int64? = nil,
            applyTextNormalization: ElevenLabsContracts3.V1.TextToDialogue.Request.Create.ApplyTextNormalization? = nil,
            usePvcAsIvc: Bool? = nil,
            previousRequestIds: [String]? = nil,
            nextRequestIds: [String]? = nil,
            audioEffects: ElevenLabs.EffectsSpecInput? = nil
        ) {
            self.inputs = inputs
            self.modelId = modelId
            self.languageCode = languageCode
            self.settings = settings
            self.previousText = previousText
            self.futureText = futureText
            self.pronunciationDictionaryLocators = pronunciationDictionaryLocators
            self.seed = seed
            self.applyTextNormalization = applyTextNormalization
            self.usePvcAsIvc = usePvcAsIvc
            self.previousRequestIds = previousRequestIds
            self.nextRequestIds = nextRequestIds
            self.audioEffects = audioEffects
        }
    }
}

extension ElevenLabsContracts3.V1.TextToDialogue.Request.Create.ApplyTextNormalization {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "auto": .auto
            case "on": .on
            case "off": .off
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .auto: "auto"
        case .on: "on"
        case .off: "off"
        case .other(let value): value
        }
    }
}

extension ElevenLabsContracts3.V1.TextToDialogue.Request.Create {
    public enum ApplyTextNormalization: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case auto
        case on
        case off
        case other(String)
    }
}
