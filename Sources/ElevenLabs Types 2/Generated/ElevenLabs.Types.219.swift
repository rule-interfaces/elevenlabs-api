public import ElevenLabs_Types_1
public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ReferencedToolCommonModel: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var type: ElevenLabs.ReferencedToolCommonModel.TypeValue

        public init(id: String, type: ElevenLabs.ReferencedToolCommonModel.TypeValue) {
            self.id = id
            self.type = type
        }
    }
}

extension ElevenLabs.ReferencedToolCommonModel.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "system": .system
            case "webhook": .webhook
            case "client": .client
            case "workflow": .workflow
            case "api_integration_webhook": .apiIntegrationWebhook
            case "mcp": .mcp
            case "code": .code
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .system: "system"
        case .webhook: "webhook"
        case .client: "client"
        case .workflow: "workflow"
        case .apiIntegrationWebhook: "api_integration_webhook"
        case .mcp: "mcp"
        case .code: "code"
        case .other(let value): value
        }
    }
}

extension ElevenLabs.ReferencedToolCommonModel {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case system
        case webhook
        case client
        case workflow
        case apiIntegrationWebhook
        case mcp
        case code
        case other(String)
    }
}
