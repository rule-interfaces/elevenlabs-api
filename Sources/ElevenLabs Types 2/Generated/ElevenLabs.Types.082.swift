import Coder_Macros
public import ElevenLabs_Types_1
public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TextBlock: Hashable, Sendable, JSON.Coded {
        @Absent(ElevenLabs.TextBlock.TypeValue.text)
        public let type: ElevenLabs.TextBlock.TypeValue
        public var value: String

        public init(value: String) {
            self.value = value
            self.type = .text
        }

        private init(type: ElevenLabs.TextBlock.TypeValue, value: String) {
            self.type = type
            self.value = value
        }
    }
}

extension ElevenLabs.TextBlock.TypeValue {
    public var description: String { rawValue }
}

extension ElevenLabs.TextBlock {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case text
    }
}
