public import ElevenLabs_Types_1
public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct WorkspaceMemberResponseModel: Hashable, Sendable, JSON.Coded {
        public var userId: String
        public var email: String
        public var isOwner: Bool
        public var isLocked: Bool
        public var firstName: String?
        public var seatType: ElevenLabs.WorkspaceMemberResponseModel.SeatType?

        public init(userId: String, email: String, isOwner: Bool, isLocked: Bool, firstName: String? = nil, seatType: ElevenLabs.WorkspaceMemberResponseModel.SeatType? = nil) {
            self.userId = userId
            self.email = email
            self.isOwner = isOwner
            self.isLocked = isLocked
            self.firstName = firstName
            self.seatType = seatType
        }
    }
}

extension ElevenLabs.WorkspaceMemberResponseModel.SeatType {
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

extension ElevenLabs.WorkspaceMemberResponseModel {
    public enum SeatType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case workspaceAdmin
        case workspaceMember
        case workspaceLiteMember
        case other(String)
    }
}
