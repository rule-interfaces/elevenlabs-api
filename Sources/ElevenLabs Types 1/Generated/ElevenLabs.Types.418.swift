import Coder_Macros
public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ImageSchema: Hashable, Sendable, JSON.Coded {
        @Absent(ElevenLabs.ImageSchema.TypeValue.image)
        public let type: ElevenLabs.ImageSchema.TypeValue
        public var title: String?
        public var description: String?

        public init(title: String? = nil, description: String? = nil) {
            self.title = title
            self.description = description
            self.type = .image
        }

        private init(type: ElevenLabs.ImageSchema.TypeValue, title: String?, description: String?) {
            self.type = type
            self.title = title
            self.description = description
        }
    }
}

extension ElevenLabs.ImageSchema.TypeValue {
    public var description: String { rawValue }
}

extension ElevenLabs.ImageSchema {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case image
    }
}
