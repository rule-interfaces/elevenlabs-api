public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ChapterContentBlockExtendableNodeResponseModel: Hashable, Sendable, JSON.Coded {
        public let type: ElevenLabs.ChapterContentBlockExtendableNodeResponseModel.TypeValue

        public init() {
            self.type = .other
        }

        private init(type: ElevenLabs.ChapterContentBlockExtendableNodeResponseModel.TypeValue) {
            self.type = type
        }
    }
}

extension ElevenLabs.ChapterContentBlockExtendableNodeResponseModel.TypeValue {
    public var description: String { rawValue }
}

extension ElevenLabs.ChapterContentBlockExtendableNodeResponseModel {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case other = "_other"
    }
}
