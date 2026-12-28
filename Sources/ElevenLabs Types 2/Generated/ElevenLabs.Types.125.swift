public import ElevenLabs_Types_1
public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TextContentPart: Hashable, Sendable, JSON.Coded {
        public let type: ElevenLabs.TextContentPart.TypeValue
        public var text: String

        public init(text: String) {
            self.text = text
            self.type = .text
        }

        private init(type: ElevenLabs.TextContentPart.TypeValue, text: String) {
            self.type = type
            self.text = text
        }
    }
}

extension ElevenLabs.TextContentPart.TypeValue {
    public var description: String { rawValue }
}

extension ElevenLabs.TextContentPart {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case text
    }
}
