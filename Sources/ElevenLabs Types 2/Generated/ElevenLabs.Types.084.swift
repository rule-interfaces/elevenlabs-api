public import ElevenLabs_Types_1
public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ReceptionTeamInviteResponse: Hashable, Sendable, JSON.Coded {
        public var email: String
        public var seatType: ElevenLabs.ReceptionTeamInviteResponse.SeatType
        public var invitingUserEmail: String?
        public var createdAtUnix: Int64?

        public init(email: String, seatType: ElevenLabs.ReceptionTeamInviteResponse.SeatType, invitingUserEmail: String? = nil, createdAtUnix: Int64? = nil) {
            self.email = email
            self.seatType = seatType
            self.invitingUserEmail = invitingUserEmail
            self.createdAtUnix = createdAtUnix
        }
    }
}

extension ElevenLabs.ReceptionTeamInviteResponse.SeatType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "workspace_admin": .workspaceAdmin
            case "workspace_member": .workspaceMember
            case "workspace_lite_member": .workspaceLiteMember
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .workspaceAdmin: "workspace_admin"
        case .workspaceMember: "workspace_member"
        case .workspaceLiteMember: "workspace_lite_member"
        case .other(let value): value
        }
    }
}

extension ElevenLabs.ReceptionTeamInviteResponse {
    public enum SeatType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case workspaceAdmin
        case workspaceMember
        case workspaceLiteMember
        case other(String)
    }
}
