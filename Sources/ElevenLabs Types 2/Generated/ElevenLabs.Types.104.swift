public import ElevenLabs_Types_1
public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ScimGroupResponseModel: Hashable, Sendable, JSON.Coded {
        public var displayName: String
        public var scimExternalId: String?
        public var createdAtUnix: Int64?
        public var updatedAtUnix: Int64?
        public var seatType: ElevenLabs.ScimGroupResponseModel.SeatType?

        public init(displayName: String, scimExternalId: String? = nil, createdAtUnix: Int64? = nil, updatedAtUnix: Int64? = nil, seatType: ElevenLabs.ScimGroupResponseModel.SeatType? = nil) {
            self.displayName = displayName
            self.scimExternalId = scimExternalId
            self.createdAtUnix = createdAtUnix
            self.updatedAtUnix = updatedAtUnix
            self.seatType = seatType
        }
    }
}

extension ElevenLabs.ScimGroupResponseModel.SeatType {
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

extension ElevenLabs.ScimGroupResponseModel {
    public enum SeatType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case workspaceAdmin
        case workspaceMember
        case workspaceLiteMember
        case other(String)
    }
}
