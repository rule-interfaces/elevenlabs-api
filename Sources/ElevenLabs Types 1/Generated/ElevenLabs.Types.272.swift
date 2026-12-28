public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ChapterContentBlockTtsNodeResponseModel: Hashable, Sendable, JSON.Coded {
        public let type: ElevenLabs.ChapterContentBlockTtsNodeResponseModel.TypeValue
        public var projectVoiceRefId: String
        public var text: String
        public var voiceId: String

        public init(projectVoiceRefId: String, text: String, voiceId: String) {
            self.projectVoiceRefId = projectVoiceRefId
            self.text = text
            self.voiceId = voiceId
            self.type = .ttsNode
        }

        private init(type: ElevenLabs.ChapterContentBlockTtsNodeResponseModel.TypeValue, projectVoiceRefId: String, text: String, voiceId: String) {
            self.type = type
            self.projectVoiceRefId = projectVoiceRefId
            self.text = text
            self.voiceId = voiceId
        }
    }
}

extension ElevenLabs.ChapterContentBlockTtsNodeResponseModel.TypeValue {
    public var description: String { rawValue }
}

extension ElevenLabs.ChapterContentBlockTtsNodeResponseModel {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case ttsNode = "tts_node"
    }
}
