import Coder_Macros
public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GuardrailUnknownVerdict: Hashable, Sendable, JSON.Coded {
        @Absent(ElevenLabs.GuardrailUnknownVerdict.TypeValue.unknown)
        public let type: ElevenLabs.GuardrailUnknownVerdict.TypeValue

        public init() {
            self.type = .unknown
        }

        private init(type: ElevenLabs.GuardrailUnknownVerdict.TypeValue) {
            self.type = type
        }
    }
}

extension ElevenLabs.GuardrailUnknownVerdict.TypeValue {
    public var description: String { rawValue }
}

extension ElevenLabs.GuardrailUnknownVerdict {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case unknown
    }
}
