public import ElevenLabs_Types
public import ElevenLabs_Types_2
public import ElevenLabs_Types_3
public import ElevenLabs_Types_5
public import Form
public import Form_Macros
public import HTTP
public import HTTP_Router
import HTTP_Router_Form
public import HTTP_Router_Interface
import HTTP_Router_JSON
public import HTTP_Router_Multipart
public import HTTP_Router_Reply
import IETF_RFC_9110
public import Interface
public import JSON

extension ElevenLabsContracts4.V1 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct SpeechToText: SpeechToText.Interface, Sendable {
        public protocol Interface {
            var transcripts: ElevenLabsContracts4.V1.SpeechToText.Transcripts { get }
            func create(
                _ query: ElevenLabsContracts4.V1.SpeechToText.Request.CreateQuery,
                _ request: ElevenLabsContracts4.V1.SpeechToText.Request.Create
            ) async throws(ElevenLabs.Failure) -> HTTP.Reply.Message<HTTP.Reply.Nothing, ElevenLabsContracts4.V1.SpeechToText.Reply.CreateReply>
        }
    }
}

extension ElevenLabsContracts4.V1.SpeechToText: HTTP.Interface {}

extension ElevenLabsContracts4.V1.SpeechToText.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/speech-to-text"
        HTTP.Query.form(ElevenLabsContracts4.V1.SpeechToText.Request.CreateQuery.self)
        HTTP.Body.multipart(ElevenLabsContracts4.V1.SpeechToText.Request.Create.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.Parts<HTTP.Reply.Nothing, HTTP.Reply.Cases<ElevenLabsContracts4.V1.SpeechToText.Reply.CreateReply>>, ElevenLabs.Failure.Refusal> {
        .init(HTTP.Reply.Parts(HTTP.Reply.Nothing(), ElevenLabsContracts4.V1.SpeechToText.Reply.CreateReply.coder), or: ElevenLabs.Failure.refusal)
    }
}

extension ElevenLabsContracts4.V1.SpeechToText {
    public enum Request {}
}

extension ElevenLabsContracts4.V1.SpeechToText.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct CreateQuery: Hashable, Sendable, Form.Coded {
        public var token: String?
        public var enableLogging: Bool?

        public init(token: String? = nil, enableLogging: Bool? = nil) {
            self.token = token
            self.enableLogging = enableLogging
        }
    }
}

extension ElevenLabsContracts4.V1.SpeechToText.Request {
    public struct Create: Hashable, Sendable, HTTP.Body.Multipart.Upload {
        public var modelId: String
        public var file: HTTP.Body.Multipart.File?
        public var languageCode: String?
        public var secondaryLanguageCodes: [String]?
        public var numbersFormat: ElevenLabsContracts4.V1.SpeechToText.Request.Create.Values.NumbersFormat?
        public var transcriptEdit: String?
        public var tagAudioEvents: Bool?
        public var numSpeakers: Int64?
        public var timestampsGranularity: ElevenLabsContracts4.V1.SpeechToText.Request.Create.Values.TimestampsGranularity?
        public var diarize: Bool?
        public var diarizationThreshold: Double?
        public var additionalFormats: ElevenLabs.Encoded<[ElevenLabs.ExportOptions]>?
        public var fileFormat: ElevenLabsContracts4.V1.SpeechToText.Request.Create.Values.FileFormat?
        public var cloudStorageUrl: String?
        public var sourceUrl: String?
        public var webhook: Bool?
        public var webhookId: String?
        public var temperature: Double?
        public var seed: Int64?
        public var useMultiChannel: Bool?
        public var multichannelOutputStyle: ElevenLabsContracts4.V1.SpeechToText.Request.Create.Values.MultichannelOutputStyle?
        public var webhookMetadata: ElevenLabsContracts4.V1.SpeechToText.Request.Create.Values.WebhookMetadata?
        public var entityDetection: ElevenLabsContracts4.V1.SpeechToText.Request.Create.Values.EntityDetection?
        public var noVerbatim: Bool?
        public var useSpeakerLibrary: Bool?
        public var detectSpeakerRoles: Bool?
        public var inferSpeakerNames: Bool?
        public var entityRedaction: ElevenLabsContracts4.V1.SpeechToText.Request.Create.Values.EntityRedaction?
        public var entityRedactionMode: String?
        public var keyterms: [String]?

        public init(
            modelId: String,
            file: HTTP.Body.Multipart.File? = nil,
            languageCode: String? = nil,
            secondaryLanguageCodes: [String]? = nil,
            numbersFormat: ElevenLabsContracts4.V1.SpeechToText.Request.Create.Values.NumbersFormat? = nil,
            transcriptEdit: String? = nil,
            tagAudioEvents: Bool? = nil,
            numSpeakers: Int64? = nil,
            timestampsGranularity: ElevenLabsContracts4.V1.SpeechToText.Request.Create.Values.TimestampsGranularity? = nil,
            diarize: Bool? = nil,
            diarizationThreshold: Double? = nil,
            additionalFormats: ElevenLabs.Encoded<[ElevenLabs.ExportOptions]>? = nil,
            fileFormat: ElevenLabsContracts4.V1.SpeechToText.Request.Create.Values.FileFormat? = nil,
            cloudStorageUrl: String? = nil,
            sourceUrl: String? = nil,
            webhook: Bool? = nil,
            webhookId: String? = nil,
            temperature: Double? = nil,
            seed: Int64? = nil,
            useMultiChannel: Bool? = nil,
            multichannelOutputStyle: ElevenLabsContracts4.V1.SpeechToText.Request.Create.Values.MultichannelOutputStyle? = nil,
            webhookMetadata: ElevenLabsContracts4.V1.SpeechToText.Request.Create.Values.WebhookMetadata? = nil,
            entityDetection: ElevenLabsContracts4.V1.SpeechToText.Request.Create.Values.EntityDetection? = nil,
            noVerbatim: Bool? = nil,
            useSpeakerLibrary: Bool? = nil,
            detectSpeakerRoles: Bool? = nil,
            inferSpeakerNames: Bool? = nil,
            entityRedaction: ElevenLabsContracts4.V1.SpeechToText.Request.Create.Values.EntityRedaction? = nil,
            entityRedactionMode: String? = nil,
            keyterms: [String]? = nil
        ) {
            self.modelId = modelId
            self.file = file
            self.languageCode = languageCode
            self.secondaryLanguageCodes = secondaryLanguageCodes
            self.numbersFormat = numbersFormat
            self.transcriptEdit = transcriptEdit
            self.tagAudioEvents = tagAudioEvents
            self.numSpeakers = numSpeakers
            self.timestampsGranularity = timestampsGranularity
            self.diarize = diarize
            self.diarizationThreshold = diarizationThreshold
            self.additionalFormats = additionalFormats
            self.fileFormat = fileFormat
            self.cloudStorageUrl = cloudStorageUrl
            self.sourceUrl = sourceUrl
            self.webhook = webhook
            self.webhookId = webhookId
            self.temperature = temperature
            self.seed = seed
            self.useMultiChannel = useMultiChannel
            self.multichannelOutputStyle = multichannelOutputStyle
            self.webhookMetadata = webhookMetadata
            self.entityDetection = entityDetection
            self.noVerbatim = noVerbatim
            self.useSpeakerLibrary = useSpeakerLibrary
            self.detectSpeakerRoles = detectSpeakerRoles
            self.inferSpeakerNames = inferSpeakerNames
            self.entityRedaction = entityRedaction
            self.entityRedactionMode = entityRedactionMode
            self.keyterms = keyterms
        }
    }
}

extension ElevenLabsContracts4.V1.SpeechToText {
    public enum Reply {}
}

extension ElevenLabsContracts4.V1.SpeechToText.Reply {
    public enum Create: Hashable, Sendable, JSON.Coded {
        indirect case speechToTextChunkResponseModel(ElevenLabs.SpeechToTextChunkResponseModel)
        indirect case multichannelSpeechToTextResponseModel(ElevenLabs.MultichannelSpeechToTextResponseModel)
        indirect case speechToTextWebhookResponseModel(ElevenLabs.SpeechToTextWebhookResponseModel)
        case other(JSON)
    }
}

extension ElevenLabsContracts4.V1.SpeechToText.Reply {
    public enum CreateReply: Hashable, Sendable {
        case ok(ElevenLabsContracts4.V1.SpeechToText.Reply.Create)
        case accepted(JSON)
    }
}

extension ElevenLabsContracts4.V1.SpeechToText.Request.Create.Values.NumbersFormat {
    public var description: String { rawValue }
}

extension ElevenLabsContracts4.V1.SpeechToText.Request.Create.Values.TimestampsGranularity {
    public var description: String { rawValue }
}

extension ElevenLabsContracts4.V1.SpeechToText.Request.Create.Values.FileFormat {
    public var description: String { rawValue }
}

extension ElevenLabsContracts4.V1.SpeechToText.Request.Create.Values.MultichannelOutputStyle {
    public var description: String { rawValue }
}

extension ElevenLabsContracts4.V1.SpeechToText.Request.Create.Values.WebhookMetadata {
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

extension ElevenLabsContracts4.V1.SpeechToText.Request.Create.Values.EntityDetection {
    public static var fields: ElevenLabs.Choices<Self> {
        .init(
            read: { (node: Form.Node) throws(Form.Error) in
                if let value = ElevenLabs.read(Form.Repeated(String.fields), node) { return .list(value) }
                if let value = ElevenLabs.read(String.fields, node) { return .text(value) }
                throw .shape(path: [], expected: "one of 2 forms")
            },
            write: { (value: Self, node: inout Form.Node) throws(Form.Error) in
                switch value {
                case .list(let value): try Form.Repeated(String.fields).serialize(value, into: &node)
                case .text(let value): try String.fields.serialize(value, into: &node)
                }
            }
        )
    }
}

extension ElevenLabsContracts4.V1.SpeechToText.Request.Create.Values.EntityRedaction {
    public static var fields: ElevenLabs.Choices<Self> {
        .init(
            read: { (node: Form.Node) throws(Form.Error) in
                if let value = ElevenLabs.read(Form.Repeated(String.fields), node) { return .list(value) }
                if let value = ElevenLabs.read(String.fields, node) { return .text(value) }
                throw .shape(path: [], expected: "one of 2 forms")
            },
            write: { (value: Self, node: inout Form.Node) throws(Form.Error) in
                switch value {
                case .list(let value): try Form.Repeated(String.fields).serialize(value, into: &node)
                case .text(let value): try String.fields.serialize(value, into: &node)
                }
            }
        )
    }
}

extension ElevenLabsContracts4.V1.SpeechToText.Request.Create.Values {
    public enum NumbersFormat: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case digits
        case words
    }
}

extension ElevenLabsContracts4.V1.SpeechToText.Request.Create.Values {
    public enum TimestampsGranularity: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case none
        case word
        case character
    }
}

extension ElevenLabsContracts4.V1.SpeechToText.Request.Create.Values {
    public enum FileFormat: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case pcmS16le16 = "pcm_s16le_16"
        case other
    }
}

extension ElevenLabsContracts4.V1.SpeechToText.Request.Create.Values {
    public enum MultichannelOutputStyle: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case separate
        case combined
    }
}

extension ElevenLabsContracts4.V1.SpeechToText.Request.Create.Values {
    public indirect enum WebhookMetadata: Hashable, Sendable, Form.Coded {
        case text(String)
        case object([String: String])
    }
}

extension ElevenLabsContracts4.V1.SpeechToText.Request.Create.Values {
    public indirect enum EntityDetection: Hashable, Sendable, Form.Coded {
        case text(String)
        case list([String])
    }
}

extension ElevenLabsContracts4.V1.SpeechToText.Request.Create.Values {
    public indirect enum EntityRedaction: Hashable, Sendable, Form.Coded {
        case text(String)
        case list([String])
    }
}

extension ElevenLabsContracts4.V1.SpeechToText.Request.Create {
    public init?(values: Values, files: [String: [HTTP.Body.Multipart.File]]) {
        self.init(
            modelId: values.modelId,
            file: files["file"]?.first,
            languageCode: values.languageCode,
            secondaryLanguageCodes: values.secondaryLanguageCodes,
            numbersFormat: values.numbersFormat,
            transcriptEdit: values.transcriptEdit,
            tagAudioEvents: values.tagAudioEvents,
            numSpeakers: values.numSpeakers,
            timestampsGranularity: values.timestampsGranularity,
            diarize: values.diarize,
            diarizationThreshold: values.diarizationThreshold,
            additionalFormats: values.additionalFormats,
            fileFormat: values.fileFormat,
            cloudStorageUrl: values.cloudStorageUrl,
            sourceUrl: values.sourceUrl,
            webhook: values.webhook,
            webhookId: values.webhookId,
            temperature: values.temperature,
            seed: values.seed,
            useMultiChannel: values.useMultiChannel,
            multichannelOutputStyle: values.multichannelOutputStyle,
            webhookMetadata: values.webhookMetadata,
            entityDetection: values.entityDetection,
            noVerbatim: values.noVerbatim,
            useSpeakerLibrary: values.useSpeakerLibrary,
            detectSpeakerRoles: values.detectSpeakerRoles,
            inferSpeakerNames: values.inferSpeakerNames,
            entityRedaction: values.entityRedaction,
            entityRedactionMode: values.entityRedactionMode,
            keyterms: values.keyterms
        )
    }

    public var values: Values {
        .init(
            modelId: modelId,
            languageCode: languageCode,
            secondaryLanguageCodes: secondaryLanguageCodes,
            numbersFormat: numbersFormat,
            transcriptEdit: transcriptEdit,
            tagAudioEvents: tagAudioEvents,
            numSpeakers: numSpeakers,
            timestampsGranularity: timestampsGranularity,
            diarize: diarize,
            diarizationThreshold: diarizationThreshold,
            additionalFormats: additionalFormats,
            fileFormat: fileFormat,
            cloudStorageUrl: cloudStorageUrl,
            sourceUrl: sourceUrl,
            webhook: webhook,
            webhookId: webhookId,
            temperature: temperature,
            seed: seed,
            useMultiChannel: useMultiChannel,
            multichannelOutputStyle: multichannelOutputStyle,
            webhookMetadata: webhookMetadata,
            entityDetection: entityDetection,
            noVerbatim: noVerbatim,
            useSpeakerLibrary: useSpeakerLibrary,
            detectSpeakerRoles: detectSpeakerRoles,
            inferSpeakerNames: inferSpeakerNames,
            entityRedaction: entityRedaction,
            entityRedactionMode: entityRedactionMode,
            keyterms: keyterms
        )
    }

    public var files: [String: [HTTP.Body.Multipart.File]] {
        var parts: [String: [HTTP.Body.Multipart.File]] = [:]
        parts["file"] = file.map { [$0] }
        return parts
    }

    public static var contentTypes: [String: String] { ["additional_formats": "application/json"] }
}

extension ElevenLabsContracts4.V1.SpeechToText.Request.Create {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        public var modelId: String
        public var languageCode: String?
        public var secondaryLanguageCodes: [String]?
        public var numbersFormat: ElevenLabsContracts4.V1.SpeechToText.Request.Create.Values.NumbersFormat?
        public var transcriptEdit: String?
        public var tagAudioEvents: Bool?
        public var numSpeakers: Int64?
        public var timestampsGranularity: ElevenLabsContracts4.V1.SpeechToText.Request.Create.Values.TimestampsGranularity?
        public var diarize: Bool?
        public var diarizationThreshold: Double?
        public var additionalFormats: ElevenLabs.Encoded<[ElevenLabs.ExportOptions]>?
        public var fileFormat: ElevenLabsContracts4.V1.SpeechToText.Request.Create.Values.FileFormat?
        public var cloudStorageUrl: String?
        public var sourceUrl: String?
        public var webhook: Bool?
        public var webhookId: String?
        public var temperature: Double?
        public var seed: Int64?
        public var useMultiChannel: Bool?
        public var multichannelOutputStyle: ElevenLabsContracts4.V1.SpeechToText.Request.Create.Values.MultichannelOutputStyle?
        public var webhookMetadata: ElevenLabsContracts4.V1.SpeechToText.Request.Create.Values.WebhookMetadata?
        public var entityDetection: ElevenLabsContracts4.V1.SpeechToText.Request.Create.Values.EntityDetection?
        public var noVerbatim: Bool?
        public var useSpeakerLibrary: Bool?
        public var detectSpeakerRoles: Bool?
        public var inferSpeakerNames: Bool?
        public var entityRedaction: ElevenLabsContracts4.V1.SpeechToText.Request.Create.Values.EntityRedaction?
        public var entityRedactionMode: String?
        public var keyterms: [String]?

        public init(
            modelId: String,
            languageCode: String? = nil,
            secondaryLanguageCodes: [String]? = nil,
            numbersFormat: ElevenLabsContracts4.V1.SpeechToText.Request.Create.Values.NumbersFormat? = nil,
            transcriptEdit: String? = nil,
            tagAudioEvents: Bool? = nil,
            numSpeakers: Int64? = nil,
            timestampsGranularity: ElevenLabsContracts4.V1.SpeechToText.Request.Create.Values.TimestampsGranularity? = nil,
            diarize: Bool? = nil,
            diarizationThreshold: Double? = nil,
            additionalFormats: ElevenLabs.Encoded<[ElevenLabs.ExportOptions]>? = nil,
            fileFormat: ElevenLabsContracts4.V1.SpeechToText.Request.Create.Values.FileFormat? = nil,
            cloudStorageUrl: String? = nil,
            sourceUrl: String? = nil,
            webhook: Bool? = nil,
            webhookId: String? = nil,
            temperature: Double? = nil,
            seed: Int64? = nil,
            useMultiChannel: Bool? = nil,
            multichannelOutputStyle: ElevenLabsContracts4.V1.SpeechToText.Request.Create.Values.MultichannelOutputStyle? = nil,
            webhookMetadata: ElevenLabsContracts4.V1.SpeechToText.Request.Create.Values.WebhookMetadata? = nil,
            entityDetection: ElevenLabsContracts4.V1.SpeechToText.Request.Create.Values.EntityDetection? = nil,
            noVerbatim: Bool? = nil,
            useSpeakerLibrary: Bool? = nil,
            detectSpeakerRoles: Bool? = nil,
            inferSpeakerNames: Bool? = nil,
            entityRedaction: ElevenLabsContracts4.V1.SpeechToText.Request.Create.Values.EntityRedaction? = nil,
            entityRedactionMode: String? = nil,
            keyterms: [String]? = nil
        ) {
            self.modelId = modelId
            self.languageCode = languageCode
            self.secondaryLanguageCodes = secondaryLanguageCodes
            self.numbersFormat = numbersFormat
            self.transcriptEdit = transcriptEdit
            self.tagAudioEvents = tagAudioEvents
            self.numSpeakers = numSpeakers
            self.timestampsGranularity = timestampsGranularity
            self.diarize = diarize
            self.diarizationThreshold = diarizationThreshold
            self.additionalFormats = additionalFormats
            self.fileFormat = fileFormat
            self.cloudStorageUrl = cloudStorageUrl
            self.sourceUrl = sourceUrl
            self.webhook = webhook
            self.webhookId = webhookId
            self.temperature = temperature
            self.seed = seed
            self.useMultiChannel = useMultiChannel
            self.multichannelOutputStyle = multichannelOutputStyle
            self.webhookMetadata = webhookMetadata
            self.entityDetection = entityDetection
            self.noVerbatim = noVerbatim
            self.useSpeakerLibrary = useSpeakerLibrary
            self.detectSpeakerRoles = detectSpeakerRoles
            self.inferSpeakerNames = inferSpeakerNames
            self.entityRedaction = entityRedaction
            self.entityRedactionMode = entityRedactionMode
            self.keyterms = keyterms
        }
    }
}

extension ElevenLabsContracts4.V1.SpeechToText.Reply.Create {
    public static var coder: ElevenLabs.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && ElevenLabs.has(json, ["language_code", "language_probability", "text", "words"]) {
                    return .speechToTextChunkResponseModel(try ElevenLabs.SpeechToTextChunkResponseModel.coder.parse(json: json))
                }
                if json.isObject && ElevenLabs.has(json, ["message", "request_id"]) {
                    return .speechToTextWebhookResponseModel(try ElevenLabs.SpeechToTextWebhookResponseModel.coder.parse(json: json))
                }
                if json.isObject && ElevenLabs.has(json, ["transcripts"]) {
                    return .multichannelSpeechToTextResponseModel(try ElevenLabs.MultichannelSpeechToTextResponseModel.coder.parse(json: json))
                }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .speechToTextChunkResponseModel(let value): try ElevenLabs.SpeechToTextChunkResponseModel.coder.json(value)
                case .multichannelSpeechToTextResponseModel(let value): try ElevenLabs.MultichannelSpeechToTextResponseModel.coder.json(value)
                case .speechToTextWebhookResponseModel(let value): try ElevenLabs.SpeechToTextWebhookResponseModel.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension ElevenLabsContracts4.V1.SpeechToText.Reply.CreateReply {
    static var coder: HTTP.Reply.Cases<ElevenLabsContracts4.V1.SpeechToText.Reply.CreateReply> {
        .init(
            reading: { (status: HTTP.Status, reply: inout HTTP.Router.Response) throws(HTTP.Router.Error) in
                switch status.code {
                case 200: .ok(try HTTP.Reply.JSON(ElevenLabsContracts4.V1.SpeechToText.Reply.Create.coder).parse(&reply))
                case 202: .accepted(try HTTP.Reply.JSON(JSON.coder).parse(&reply))
                default: throw .malformed
                }
            },
            writing: { (value: ElevenLabsContracts4.V1.SpeechToText.Reply.CreateReply, status: HTTP.Status, reply: inout HTTP.Router.Response) throws(HTTP.Router.Error) in
                switch (value, status.code) {
                case (.ok(let value), 200): try HTTP.Reply.JSON(ElevenLabsContracts4.V1.SpeechToText.Reply.Create.coder).serialize(value, into: &reply)
                case (.accepted(let value), 202): try HTTP.Reply.JSON(JSON.coder).serialize(value, into: &reply)
                default: throw .unprintable
                }
            }
        )
    }
}
