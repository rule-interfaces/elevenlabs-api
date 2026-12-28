import Coder_Macros
public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OrbAvatar: Hashable, Sendable, JSON.Coded {
        @Absent(ElevenLabs.OrbAvatar.TypeValue.orb)
        public let type: ElevenLabs.OrbAvatar.TypeValue
        @Named("color_1")
        public var color1: String?
        @Named("color_2")
        public var color2: String?

        public init(color1: String? = nil, color2: String? = nil) {
            self.color1 = color1
            self.color2 = color2
            self.type = .orb
        }

        private init(type: ElevenLabs.OrbAvatar.TypeValue, color1: String?, color2: String?) {
            self.type = type
            self.color1 = color1
            self.color2 = color2
        }
    }
}

extension ElevenLabs.OrbAvatar.TypeValue {
    public var description: String { rawValue }
}

extension ElevenLabs.OrbAvatar {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case orb
    }
}
