import Coder_Macros
public import ElevenLabs_Types_1
public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PostDialDigitsStatic: Hashable, Sendable, JSON.Coded {
        @Absent(ElevenLabs.PostDialDigitsStatic.TypeValue.`static`)
        public let type: ElevenLabs.PostDialDigitsStatic.TypeValue
        public var value: String

        public init(value: String) {
            self.value = value
            self.type = .`static`
        }

        private init(type: ElevenLabs.PostDialDigitsStatic.TypeValue, value: String) {
            self.type = type
            self.value = value
        }
    }
}

extension ElevenLabs.PostDialDigitsStatic.TypeValue {
    public var description: String { rawValue }
}

extension ElevenLabs.PostDialDigitsStatic {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case `static`
    }
}
