public import ElevenLabs_Types_1
public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct StreamEndedData: Hashable, Sendable, JSON.Coded {
        public var status: ElevenLabs.StreamEndedData.Status
        public var error: ElevenLabs.AgentOutputError?
        public var requiredActions: [ElevenLabs.ClientToolCallRequiredAction]?

        public init(status: ElevenLabs.StreamEndedData.Status, error: ElevenLabs.AgentOutputError? = nil, requiredActions: [ElevenLabs.ClientToolCallRequiredAction]? = nil) {
            self.status = status
            self.error = error
            self.requiredActions = requiredActions
        }
    }
}

extension ElevenLabs.StreamEndedData.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "in_progress": .inProgress
            case "completed": .completed
            case "requires_action": .requiresAction
            case "failed": .failed
            case "timed_out": .timedOut
            case "interrupted": .interrupted
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .inProgress: "in_progress"
        case .completed: "completed"
        case .requiresAction: "requires_action"
        case .failed: "failed"
        case .timedOut: "timed_out"
        case .interrupted: "interrupted"
        case .other(let value): value
        }
    }
}

extension ElevenLabs.StreamEndedData {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case inProgress
        case completed
        case requiresAction
        case failed
        case timedOut
        case interrupted
        case other(String)
    }
}
