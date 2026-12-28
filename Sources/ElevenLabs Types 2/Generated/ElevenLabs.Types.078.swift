public import ElevenLabs_Types_1
public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamInviteRequest: Hashable, Sendable, JSON.Coded {
        public var email: String
        public var role: ElevenLabs.TeamInviteRequest.Role?

        public init(email: String, role: ElevenLabs.TeamInviteRequest.Role? = nil) {
            self.email = email
            self.role = role
        }
    }
}

extension ElevenLabs.TeamInviteRequest.Role {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "workspace_admin": .workspaceAdmin
            case "workspace_member": .workspaceMember
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .workspaceAdmin: "workspace_admin"
        case .workspaceMember: "workspace_member"
        case .other(let value): value
        }
    }
}

extension ElevenLabs.TeamInviteRequest {
    public enum Role: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case workspaceAdmin
        case workspaceMember
        case other(String)
    }
}
