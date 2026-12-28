import Coder_Macros
public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DependentAvailableMCPServerIdentifier: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var name: String
        @Absent(ElevenLabs.DependentAvailableMCPServerIdentifier.TypeValue.available)
        public let type: ElevenLabs.DependentAvailableMCPServerIdentifier.TypeValue
        public var createdAtUnixSecs: Int64
        public var accessLevel: ElevenLabs.DependentAvailableMCPServerIdentifier.AccessLevel

        public init(id: String, name: String, createdAtUnixSecs: Int64, accessLevel: ElevenLabs.DependentAvailableMCPServerIdentifier.AccessLevel) {
            self.id = id
            self.name = name
            self.createdAtUnixSecs = createdAtUnixSecs
            self.accessLevel = accessLevel
            self.type = .available
        }

        private init(
            id: String,
            name: String,
            type: ElevenLabs.DependentAvailableMCPServerIdentifier.TypeValue,
            createdAtUnixSecs: Int64,
            accessLevel: ElevenLabs.DependentAvailableMCPServerIdentifier.AccessLevel
        ) {
            self.id = id
            self.name = name
            self.type = type
            self.createdAtUnixSecs = createdAtUnixSecs
            self.accessLevel = accessLevel
        }
    }
}

extension ElevenLabs.DependentAvailableMCPServerIdentifier.TypeValue {
    public var description: String { rawValue }
}

extension ElevenLabs.DependentAvailableMCPServerIdentifier.AccessLevel {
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

extension ElevenLabs.DependentAvailableMCPServerIdentifier {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case available
    }
}

extension ElevenLabs.DependentAvailableMCPServerIdentifier {
    public enum AccessLevel: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case admin
        case editor
        case commenter
        case viewer
        case other(String)
    }
}
