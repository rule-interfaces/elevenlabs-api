public import ElevenLabs_Types_1
public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TicketSLAPolicyTargetOutput: Hashable, Sendable, JSON.Coded {
        public var metric: ElevenLabs.TicketSLAPolicyTargetOutput.Metric
        public var durationSecs: Int64
        public var priority: ElevenLabs.TicketSLAPolicyTargetOutput.Priority?

        public init(metric: ElevenLabs.TicketSLAPolicyTargetOutput.Metric, durationSecs: Int64, priority: ElevenLabs.TicketSLAPolicyTargetOutput.Priority? = nil) {
            self.metric = metric
            self.durationSecs = durationSecs
            self.priority = priority
        }
    }
}

extension ElevenLabs.TicketSLAPolicyTargetOutput.Metric {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "first_response": .firstResponse
            case "resolution": .resolution
            case "next_response": .nextResponse
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .firstResponse: "first_response"
        case .resolution: "resolution"
        case .nextResponse: "next_response"
        case .other(let value): value
        }
    }
}

extension ElevenLabs.TicketSLAPolicyTargetOutput.Priority {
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

extension ElevenLabs.TicketSLAPolicyTargetOutput {
    public enum Metric: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case firstResponse
        case resolution
        case nextResponse
        case other(String)
    }
}

extension ElevenLabs.TicketSLAPolicyTargetOutput {
    public enum Priority: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case low
        case medium
        case high
        case urgent
        case other(String)
    }
}
