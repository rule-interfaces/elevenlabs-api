public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IssuePriorityChangeResponseModel: Hashable, Sendable, JSON.Coded {
        public var changedByUserId: String
        public var changedAtUnixSecs: Int64
        public var priority: ElevenLabs.IssuePriorityChangeResponseModel.Priority?

        public init(changedByUserId: String, changedAtUnixSecs: Int64, priority: ElevenLabs.IssuePriorityChangeResponseModel.Priority? = nil) {
            self.changedByUserId = changedByUserId
            self.changedAtUnixSecs = changedAtUnixSecs
            self.priority = priority
        }
    }
}

extension ElevenLabs.IssuePriorityChangeResponseModel.Priority {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "low": .low
            case "medium": .medium
            case "high": .high
            case "urgent": .urgent
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .low: "low"
        case .medium: "medium"
        case .high: "high"
        case .urgent: "urgent"
        case .other(let value): value
        }
    }
}

extension ElevenLabs.IssuePriorityChangeResponseModel {
    public enum Priority: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case low
        case medium
        case high
        case urgent
        case other(String)
    }
}
