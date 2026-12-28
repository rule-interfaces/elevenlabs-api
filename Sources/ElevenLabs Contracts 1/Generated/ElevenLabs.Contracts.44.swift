public import ElevenLabs_Types
public import ElevenLabs_Types_3
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension ElevenLabsContracts1.V1.Convai.Agent.LlmUsage {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Calculate: Calculate.Interface, Sendable {
        public protocol Interface {
            func create(
                agentId: String,
                _ request: ElevenLabsContracts1.V1.Convai.Agent.LlmUsage.Calculate.Request.Create
            ) async throws(ElevenLabs.Failure) -> ElevenLabs.LLMUsageCalculatorResponseModel
        }
    }
}

extension ElevenLabsContracts1.V1.Convai.Agent.LlmUsage.Calculate: HTTP.Interface {}

extension ElevenLabsContracts1.V1.Convai.Agent.LlmUsage.Calculate.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/convai/agent"
        \.agentId
        "llm-usage/calculate"
        HTTP.Body.json(ElevenLabsContracts1.V1.Convai.Agent.LlmUsage.Calculate.Request.Create.self)
    }
}

extension ElevenLabsContracts1.V1.Convai.Agent.LlmUsage.Calculate {
    public enum Request {}
}

extension ElevenLabsContracts1.V1.Convai.Agent.LlmUsage.Calculate.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var promptLength: Int64?
        public var numberOfPages: Int64?
        public var ragEnabled: Bool?
        public var serviceTier: ElevenLabsContracts1.V1.Convai.Agent.LlmUsage.Calculate.Request.Create.ServiceTier?

        public init(
            promptLength: Int64? = nil,
            numberOfPages: Int64? = nil,
            ragEnabled: Bool? = nil,
            serviceTier: ElevenLabsContracts1.V1.Convai.Agent.LlmUsage.Calculate.Request.Create.ServiceTier? = nil
        ) {
            self.promptLength = promptLength
            self.numberOfPages = numberOfPages
            self.ragEnabled = ragEnabled
            self.serviceTier = serviceTier
        }
    }
}

extension ElevenLabsContracts1.V1.Convai.Agent.LlmUsage.Calculate.Request.Create.ServiceTier {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "standard": .standard
            case "fast": .fast
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .standard: "standard"
        case .fast: "fast"
        case .other(let value): value
        }
    }
}

extension ElevenLabsContracts1.V1.Convai.Agent.LlmUsage.Calculate.Request.Create {
    public enum ServiceTier: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case standard
        case fast
        case other(String)
    }
}
