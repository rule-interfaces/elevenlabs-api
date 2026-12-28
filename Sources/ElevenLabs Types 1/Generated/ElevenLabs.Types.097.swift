import Coder_Macros
public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DependentAvailableAgentIdentifier: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var name: String
        @Absent(ElevenLabs.DependentAvailableAgentIdentifier.TypeValue.available)
        public let type: ElevenLabs.DependentAvailableAgentIdentifier.TypeValue
        public var createdAtUnixSecs: Int64
        public var accessLevel: ElevenLabs.DependentAvailableAgentIdentifier.AccessLevel
        public var referencedResourceIds: [String]?

        public init(id: String, name: String, createdAtUnixSecs: Int64, accessLevel: ElevenLabs.DependentAvailableAgentIdentifier.AccessLevel, referencedResourceIds: [String]? = nil) {
            self.id = id
            self.name = name
            self.createdAtUnixSecs = createdAtUnixSecs
            self.accessLevel = accessLevel
            self.referencedResourceIds = referencedResourceIds
            self.type = .available
        }

        private init(
            id: String,
            name: String,
            type: ElevenLabs.DependentAvailableAgentIdentifier.TypeValue,
            createdAtUnixSecs: Int64,
            accessLevel: ElevenLabs.DependentAvailableAgentIdentifier.AccessLevel,
            referencedResourceIds: [String]?
        ) {
            self.id = id
            self.name = name
            self.type = type
            self.createdAtUnixSecs = createdAtUnixSecs
            self.accessLevel = accessLevel
            self.referencedResourceIds = referencedResourceIds
        }
    }
}

extension ElevenLabs.DependentAvailableAgentIdentifier.TypeValue {
    public var description: String { rawValue }
}

extension ElevenLabs.DependentAvailableAgentIdentifier.AccessLevel {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "admin": .admin
            case "editor": .editor
            case "commenter": .commenter
            case "viewer": .viewer
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .admin: "admin"
        case .editor: "editor"
        case .commenter: "commenter"
        case .viewer: "viewer"
        case .other(let value): value
        }
    }
}

extension ElevenLabs.DependentAvailableAgentIdentifier {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case available
    }
}

extension ElevenLabs.DependentAvailableAgentIdentifier {
    public enum AccessLevel: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case admin
        case editor
        case commenter
        case viewer
        case other(String)
    }
}
