import Coder_Macros
public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DependentAvailableToolIdentifier: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var name: String
        @Absent(ElevenLabs.DependentAvailableToolIdentifier.TypeValue.available)
        public let type: ElevenLabs.DependentAvailableToolIdentifier.TypeValue
        public var createdAtUnixSecs: Int64
        public var accessLevel: ElevenLabs.DependentAvailableToolIdentifier.AccessLevel

        public init(id: String, name: String, createdAtUnixSecs: Int64, accessLevel: ElevenLabs.DependentAvailableToolIdentifier.AccessLevel) {
            self.id = id
            self.name = name
            self.createdAtUnixSecs = createdAtUnixSecs
            self.accessLevel = accessLevel
            self.type = .available
        }

        private init(
            id: String,
            name: String,
            type: ElevenLabs.DependentAvailableToolIdentifier.TypeValue,
            createdAtUnixSecs: Int64,
            accessLevel: ElevenLabs.DependentAvailableToolIdentifier.AccessLevel
        ) {
            self.id = id
            self.name = name
            self.type = type
            self.createdAtUnixSecs = createdAtUnixSecs
            self.accessLevel = accessLevel
        }
    }
}

extension ElevenLabs.DependentAvailableToolIdentifier.TypeValue {
    public var description: String { rawValue }
}

extension ElevenLabs.DependentAvailableToolIdentifier.AccessLevel {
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

extension ElevenLabs.DependentAvailableToolIdentifier {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case available
    }
}

extension ElevenLabs.DependentAvailableToolIdentifier {
    public enum AccessLevel: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case admin
        case editor
        case commenter
        case viewer
        case other(String)
    }
}
