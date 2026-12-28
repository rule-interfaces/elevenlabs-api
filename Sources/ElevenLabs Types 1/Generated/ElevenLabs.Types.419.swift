import Coder_Macros
public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AudioSchema: Hashable, Sendable, JSON.Coded {
        @Absent(ElevenLabs.AudioSchema.TypeValue.audio)
        public let type: ElevenLabs.AudioSchema.TypeValue
        public var title: String?
        public var description: String?

        public init(title: String? = nil, description: String? = nil) {
            self.title = title
            self.description = description
            self.type = .audio
        }

        private init(type: ElevenLabs.AudioSchema.TypeValue, title: String?, description: String?) {
            self.type = type
            self.title = title
            self.description = description
        }
    }
}

extension ElevenLabs.AudioSchema.TypeValue {
    public var description: String { rawValue }
}

extension ElevenLabs.AudioSchema {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case audio
    }
}
