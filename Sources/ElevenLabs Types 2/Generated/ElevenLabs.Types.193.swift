public import ElevenLabs_Types_1
public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct WorkspaceWebhookUsageResponseModel: Hashable, Sendable, JSON.Coded {
        public var usageType: ElevenLabs.WorkspaceWebhookUsageResponseModel.UsageType

        public init(usageType: ElevenLabs.WorkspaceWebhookUsageResponseModel.UsageType) {
            self.usageType = usageType
        }
    }
}

extension ElevenLabs.WorkspaceWebhookUsageResponseModel.UsageType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "ConvAI Agent Settings": .convAiAgentSettings
            case "ConvAI Settings": .convAiSettings
            case "Voice Library Removal Notices": .voiceLibraryRemovalNotices
            case "Speech to Text": .speechToText
            case "Agent QA Evaluations": .agentQaEvaluations
            case "ConvAI Alerting": .convAiAlerting
            case "Flows": .flows
            case "Dubbing": .dubbing
            case "Support Tickets": .supportTickets
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .convAiAgentSettings: "ConvAI Agent Settings"
        case .convAiSettings: "ConvAI Settings"
        case .voiceLibraryRemovalNotices: "Voice Library Removal Notices"
        case .speechToText: "Speech to Text"
        case .agentQaEvaluations: "Agent QA Evaluations"
        case .convAiAlerting: "ConvAI Alerting"
        case .flows: "Flows"
        case .dubbing: "Dubbing"
        case .supportTickets: "Support Tickets"
        case .other(let value): value
        }
    }
}

extension ElevenLabs.WorkspaceWebhookUsageResponseModel {
    public enum UsageType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case convAiAgentSettings
        case convAiSettings
        case voiceLibraryRemovalNotices
        case speechToText
        case agentQaEvaluations
        case convAiAlerting
        case flows
        case dubbing
        case supportTickets
        case other(String)
    }
}
