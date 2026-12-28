public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IssueStatusChangeResponseModel: Hashable, Sendable, JSON.Coded {
        public var status: ElevenLabs.IssueStatusChangeResponseModel.Status
        public var changedAtUnixSecs: Int64
        public var changedByUserId: String?

        public init(status: ElevenLabs.IssueStatusChangeResponseModel.Status, changedAtUnixSecs: Int64, changedByUserId: String? = nil) {
            self.status = status
            self.changedAtUnixSecs = changedAtUnixSecs
            self.changedByUserId = changedByUserId
        }
    }
}

extension ElevenLabs.IssueStatusChangeResponseModel.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "open": .open
            case "in_progress": .inProgress
            case "resolved": .resolved
            case "cancelled": .cancelled
            case "merged": .merged
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .open: "open"
        case .inProgress: "in_progress"
        case .resolved: "resolved"
        case .cancelled: "cancelled"
        case .merged: "merged"
        case .other(let value): value
        }
    }
}

extension ElevenLabs.IssueStatusChangeResponseModel {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case open
        case inProgress
        case resolved
        case cancelled
        case merged
        case other(String)
    }
}
