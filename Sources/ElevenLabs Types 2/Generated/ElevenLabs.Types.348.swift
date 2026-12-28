import Coder_Macros
public import ElevenLabs_Types_1
public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct VideoSchema: Hashable, Sendable, JSON.Coded {
        @Absent(ElevenLabs.VideoSchema.TypeValue.video)
        public let type: ElevenLabs.VideoSchema.TypeValue
        public var title: String?
        public var description: String?

        public init(title: String? = nil, description: String? = nil) {
            self.title = title
            self.description = description
            self.type = .video
        }

        private init(type: ElevenLabs.VideoSchema.TypeValue, title: String?, description: String?) {
            self.type = type
            self.title = title
            self.description = description
        }
    }
}

extension ElevenLabs.VideoSchema.TypeValue {
    public var description: String { rawValue }
}

extension ElevenLabs.VideoSchema {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case video
    }
}
