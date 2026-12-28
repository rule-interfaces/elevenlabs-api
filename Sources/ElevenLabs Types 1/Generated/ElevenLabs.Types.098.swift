import Coder_Macros
public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DependentUnknownAgentIdentifier: Hashable, Sendable, JSON.Coded {
        public var id: String
        @Absent(ElevenLabs.DependentUnknownAgentIdentifier.TypeValue.unknown)
        public let type: ElevenLabs.DependentUnknownAgentIdentifier.TypeValue
        public var referencedResourceIds: [String]?

        public init(id: String, referencedResourceIds: [String]? = nil) {
            self.id = id
            self.referencedResourceIds = referencedResourceIds
            self.type = .unknown
        }

        private init(id: String, type: ElevenLabs.DependentUnknownAgentIdentifier.TypeValue, referencedResourceIds: [String]?) {
            self.id = id
            self.type = type
            self.referencedResourceIds = referencedResourceIds
        }
    }
}

extension ElevenLabs.DependentUnknownAgentIdentifier.TypeValue {
    public var description: String { rawValue }
}

extension ElevenLabs.DependentUnknownAgentIdentifier {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case unknown
    }
}
