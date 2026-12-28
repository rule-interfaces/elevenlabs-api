import Coder_Macros
public import ElevenLabs_Types_1
public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct URLAvatar: Hashable, Sendable, JSON.Coded {
        @Absent(ElevenLabs.URLAvatar.TypeValue.url)
        public let type: ElevenLabs.URLAvatar.TypeValue
        public var customUrl: String?

        public init(customUrl: String? = nil) {
            self.customUrl = customUrl
            self.type = .url
        }

        private init(type: ElevenLabs.URLAvatar.TypeValue, customUrl: String?) {
            self.type = type
            self.customUrl = customUrl
        }
    }
}

extension ElevenLabs.URLAvatar.TypeValue {
    public var description: String { rawValue }
}

extension ElevenLabs.URLAvatar {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case url
    }
}
