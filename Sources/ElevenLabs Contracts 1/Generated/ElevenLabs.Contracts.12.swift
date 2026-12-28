public import ElevenLabs_Types
public import ElevenLabs_Types_1
public import ElevenLabs_Types_6
public import Form
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension ElevenLabsContracts1.V1.Convai.Agents {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Create: Create.Interface, Sendable {
        public protocol Interface {
            func create(
                _ query: ElevenLabsContracts1.V1.Convai.Agents.Create.Request.CreateQuery,
                _ request: ElevenLabsContracts1.V1.Convai.Agents.Create.Request.Create
            ) async throws(ElevenLabs.Failure) -> ElevenLabs.CreateAgentResponseModel
        }
    }
}

extension ElevenLabsContracts1.V1.Convai.Agents.Create: HTTP.Interface {}

extension ElevenLabsContracts1.V1.Convai.Agents.Create.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/convai/agents/create"
        HTTP.Query.form(ElevenLabsContracts1.V1.Convai.Agents.Create.Request.CreateQuery.self)
        HTTP.Body.json(ElevenLabsContracts1.V1.Convai.Agents.Create.Request.Create.self)
    }
}

extension ElevenLabsContracts1.V1.Convai.Agents.Create {
    public enum Request {}
}

extension ElevenLabsContracts1.V1.Convai.Agents.Create.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct CreateQuery: Hashable, Sendable, Form.Coded {
        public var enableVersioning: Bool?

        public init(enableVersioning: Bool? = nil) {
            self.enableVersioning = enableVersioning
        }
    }
}

extension ElevenLabsContracts1.V1.Convai.Agents.Create.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var conversationConfig: ElevenLabs.ConversationalConfigAPIModelInput
        public var platformSettings: ElevenLabs.AgentPlatformSettingsRequestModel?
        public var workflow: ElevenLabs.AgentWorkflowRequestModel?
        public var name: String?
        public var tags: [String]?

        @inline(never)
        public init(
            conversationConfig: ElevenLabs.ConversationalConfigAPIModelInput,
            platformSettings: ElevenLabs.AgentPlatformSettingsRequestModel? = nil,
            workflow: ElevenLabs.AgentWorkflowRequestModel? = nil,
            name: String? = nil,
            tags: [String]? = nil
        ) {
            self.conversationConfig = conversationConfig
            self.platformSettings = platformSettings
            self.workflow = workflow
            self.name = name
            self.tags = tags
        }
    }
}
