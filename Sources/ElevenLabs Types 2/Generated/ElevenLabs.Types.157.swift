public import ElevenLabs_Types_1
public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TicketSLASummaryResponse: Hashable, Sendable, JSON.Coded {
        public var metric: ElevenLabs.TicketSLASummaryResponse.Metric
        public var durationSecs: Int64
        public var startedAtUnixSecs: Int64
        public var dueAtUnixSecs: Int64

        public init(metric: ElevenLabs.TicketSLASummaryResponse.Metric, durationSecs: Int64, startedAtUnixSecs: Int64, dueAtUnixSecs: Int64) {
            self.metric = metric
            self.durationSecs = durationSecs
            self.startedAtUnixSecs = startedAtUnixSecs
            self.dueAtUnixSecs = dueAtUnixSecs
        }
    }
}

extension ElevenLabs.TicketSLASummaryResponse.Metric {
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

extension ElevenLabs.TicketSLASummaryResponse {
    public enum Metric: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case firstResponse
        case resolution
        case nextResponse
        case other(String)
    }
}
