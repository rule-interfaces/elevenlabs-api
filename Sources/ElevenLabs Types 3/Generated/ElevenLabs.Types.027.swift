public import ElevenLabs_Types_1
public import ElevenLabs_Types_2
public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ConversationTurn: Hashable, Sendable, JSON.Coded {
        public var turnId: String
        public var status: ElevenLabs.ConversationTurn.Status
        public var output: [ElevenLabs.TextOutputItem]?
        public var error: ElevenLabs.AgentOutputError?
        public var requiredActions: [ElevenLabs.ClientToolCallRequiredAction]?
        public var streamCursor: String?

        public init(
            turnId: String,
            status: ElevenLabs.ConversationTurn.Status,
            output: [ElevenLabs.TextOutputItem]? = nil,
            error: ElevenLabs.AgentOutputError? = nil,
            requiredActions: [ElevenLabs.ClientToolCallRequiredAction]? = nil,
            streamCursor: String? = nil
        ) {
            self.turnId = turnId
            self.status = status
            self.output = output
            self.error = error
            self.requiredActions = requiredActions
            self.streamCursor = streamCursor
        }
    }
}

extension ElevenLabs.ConversationTurn.Status {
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

extension ElevenLabs.ConversationTurn {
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
