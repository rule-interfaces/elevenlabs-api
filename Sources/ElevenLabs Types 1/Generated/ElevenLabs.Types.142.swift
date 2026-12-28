import Coder_Macros
public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DependentUnknownToolIdentifier: Hashable, Sendable, JSON.Coded {
        @Absent(ElevenLabs.DependentUnknownToolIdentifier.TypeValue.unknown)
        public let type: ElevenLabs.DependentUnknownToolIdentifier.TypeValue
        public var id: String

        public init(id: String) {
            self.id = id
            self.type = .unknown
        }

        private init(type: ElevenLabs.DependentUnknownToolIdentifier.TypeValue, id: String) {
            self.type = type
            self.id = id
        }
    }
}

extension ElevenLabs.DependentUnknownToolIdentifier.TypeValue {
    public var description: String { rawValue }
}

extension ElevenLabs.DependentUnknownToolIdentifier {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case unknown
    }
}
