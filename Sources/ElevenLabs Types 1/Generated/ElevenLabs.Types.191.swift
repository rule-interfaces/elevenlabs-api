import Coder_Macros
public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ImageAvatar: Hashable, Sendable, JSON.Coded {
        @Absent(ElevenLabs.ImageAvatar.TypeValue.image)
        public let type: ElevenLabs.ImageAvatar.TypeValue
        public var url: String?

        public init(url: String? = nil) {
            self.url = url
            self.type = .image
        }

        private init(type: ElevenLabs.ImageAvatar.TypeValue, url: String?) {
            self.type = type
            self.url = url
        }
    }
}

extension ElevenLabs.ImageAvatar.TypeValue {
    public var description: String { rawValue }
}

extension ElevenLabs.ImageAvatar {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case image
    }
}
