import Coder_Macros
public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DependentUnknownMCPServerIdentifier: Hashable, Sendable, JSON.Coded {
        public var id: String
        @Absent(ElevenLabs.DependentUnknownMCPServerIdentifier.TypeValue.unknown)
        public let type: ElevenLabs.DependentUnknownMCPServerIdentifier.TypeValue

        public init(id: String) {
            self.id = id
            self.type = .unknown
        }

        private init(id: String, type: ElevenLabs.DependentUnknownMCPServerIdentifier.TypeValue) {
            self.id = id
            self.type = type
        }
    }
}

extension ElevenLabs.DependentUnknownMCPServerIdentifier.TypeValue {
    public var description: String { rawValue }
}

extension ElevenLabs.DependentUnknownMCPServerIdentifier {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case unknown
    }
}
