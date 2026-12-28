public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ConversationGroupSharingSummary: Hashable, Sendable, JSON.Coded {
        public var peopleCount: Int64
        public var sharedWithEveryone: Bool?
        public var everyoneRole: ElevenLabs.ConversationGroupSharingSummary.EveryoneRole?

        public init(peopleCount: Int64, sharedWithEveryone: Bool? = nil, everyoneRole: ElevenLabs.ConversationGroupSharingSummary.EveryoneRole? = nil) {
            self.peopleCount = peopleCount
            self.sharedWithEveryone = sharedWithEveryone
            self.everyoneRole = everyoneRole
        }
    }
}

extension ElevenLabs.ConversationGroupSharingSummary.EveryoneRole {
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

extension ElevenLabs.ConversationGroupSharingSummary {
    public enum EveryoneRole: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case admin
        case editor
        case commenter
        case viewer
        case other(String)
    }
}
