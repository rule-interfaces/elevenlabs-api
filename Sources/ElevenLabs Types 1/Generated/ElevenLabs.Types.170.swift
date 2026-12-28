public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ChapterContentParagraphTtsNodeInputModel: Hashable, Sendable, JSON.Coded {
        public let type: ElevenLabs.ChapterContentParagraphTtsNodeInputModel.TypeValue
        public var text: String
        public var voiceId: String

        public init(text: String, voiceId: String) {
            self.text = text
            self.voiceId = voiceId
            self.type = .ttsNode
        }

        private init(type: ElevenLabs.ChapterContentParagraphTtsNodeInputModel.TypeValue, text: String, voiceId: String) {
            self.type = type
            self.text = text
            self.voiceId = voiceId
        }
    }
}

extension ElevenLabs.ChapterContentParagraphTtsNodeInputModel.TypeValue {
    public var description: String { rawValue }
}

extension ElevenLabs.ChapterContentParagraphTtsNodeInputModel {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case ttsNode = "tts_node"
    }
}
