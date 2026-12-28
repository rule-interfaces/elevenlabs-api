public import ElevenLabs_Types_1
public import ElevenLabs_Types_3
public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SpeechHistoryItemResponseModel: Hashable, Sendable, JSON.Coded {
        public var historyItemId: String
        public var dateUnix: Int64
        public var characterCountChangeFrom: Int64
        public var characterCountChangeTo: Int64
        public var contentType: String
        public var state: JSON
        public var requestId: String?
        public var voiceId: String?
        public var modelId: String?
        public var voiceName: String?
        public var voiceCategory: ElevenLabs.SpeechHistoryItemResponseModel.VoiceCategory?
        public var text: String?
        public var settings: JSON?
        public var shareLinkId: String?
        public var source: ElevenLabs.SpeechHistoryItemResponseModel.Source?
        public var alignments: ElevenLabs.HistoryAlignmentsResponseModel?
        public var dialogue: [ElevenLabs.DialogueInputResponseModel]?
        public var outputFormat: String?

        public init(
            historyItemId: String,
            dateUnix: Int64,
            characterCountChangeFrom: Int64,
            characterCountChangeTo: Int64,
            contentType: String,
            state: JSON,
            requestId: String? = nil,
            voiceId: String? = nil,
            modelId: String? = nil,
            voiceName: String? = nil,
            voiceCategory: ElevenLabs.SpeechHistoryItemResponseModel.VoiceCategory? = nil,
            text: String? = nil,
            settings: JSON? = nil,
            shareLinkId: String? = nil,
            source: ElevenLabs.SpeechHistoryItemResponseModel.Source? = nil,
            alignments: ElevenLabs.HistoryAlignmentsResponseModel? = nil,
            dialogue: [ElevenLabs.DialogueInputResponseModel]? = nil,
            outputFormat: String? = nil
        ) {
            self.historyItemId = historyItemId
            self.dateUnix = dateUnix
            self.characterCountChangeFrom = characterCountChangeFrom
            self.characterCountChangeTo = characterCountChangeTo
            self.contentType = contentType
            self.state = state
            self.requestId = requestId
            self.voiceId = voiceId
            self.modelId = modelId
            self.voiceName = voiceName
            self.voiceCategory = voiceCategory
            self.text = text
            self.settings = settings
            self.shareLinkId = shareLinkId
            self.source = source
            self.alignments = alignments
            self.dialogue = dialogue
            self.outputFormat = outputFormat
        }
    }
}

extension ElevenLabs.SpeechHistoryItemResponseModel.VoiceCategory {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "premade": .premade
            case "cloned": .cloned
            case "generated": .generated
            case "professional": .professional
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .premade: "premade"
        case .cloned: "cloned"
        case .generated: "generated"
        case .professional: "professional"
        case .other(let value): value
        }
    }
}

extension ElevenLabs.SpeechHistoryItemResponseModel.Source {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "TTS": .tts
            case "STS": .sts
            case "Projects": .projects
            case "PD": .pd
            case "AN": .an
            case "Dubbing": .dubbing
            case "PlayAPI": .playApi
            case "ConvAI": .convAi
            case "VoiceGeneration": .voiceGeneration
            case "InVPC": .inVpc
            case "Flows": .flows
            case "VoicePreview": .voicePreview
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .tts: "TTS"
        case .sts: "STS"
        case .projects: "Projects"
        case .pd: "PD"
        case .an: "AN"
        case .dubbing: "Dubbing"
        case .playApi: "PlayAPI"
        case .convAi: "ConvAI"
        case .voiceGeneration: "VoiceGeneration"
        case .inVpc: "InVPC"
        case .flows: "Flows"
        case .voicePreview: "VoicePreview"
        case .other(let value): value
        }
    }
}

extension ElevenLabs.SpeechHistoryItemResponseModel {
    public enum VoiceCategory: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case premade
        case cloned
        case generated
        case professional
        case other(String)
    }
}

extension ElevenLabs.SpeechHistoryItemResponseModel {
    public enum Source: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case tts
        case sts
        case projects
        case pd
        case an
        case dubbing
        case playApi
        case convAi
        case voiceGeneration
        case inVpc
        case flows
        case voicePreview
        case other(String)
    }
}
