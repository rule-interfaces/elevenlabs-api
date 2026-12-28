import Coder_Macros
public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CustomSIPHeader: Hashable, Sendable, JSON.Coded {
        @Absent(ElevenLabs.CustomSIPHeader.TypeValue.`static`)
        public let type: ElevenLabs.CustomSIPHeader.TypeValue
        public var key: String
        public var value: String

        public init(key: String, value: String) {
            self.key = key
            self.value = value
            self.type = .`static`
        }

        private init(type: ElevenLabs.CustomSIPHeader.TypeValue, key: String, value: String) {
            self.type = type
            self.key = key
            self.value = value
        }
    }
}

extension ElevenLabs.CustomSIPHeader.TypeValue {
    public var description: String { rawValue }
}

extension ElevenLabs.CustomSIPHeader {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case `static`
    }
}
