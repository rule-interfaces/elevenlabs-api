public import ElevenLabs_Types
public import ElevenLabs_Types_4
public import Form
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
import JSON

extension ElevenLabsContracts2.V1.Convai.McpServers {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Tools: Tools.Interface, Sendable {
        public protocol Interface {
            func list(mcpServerId: String, _ query: ElevenLabsContracts2.V1.Convai.McpServers.Tools.Request.ListQuery) async throws(ElevenLabs.Failure) -> ElevenLabs.ListMCPToolsResponseModel
        }
    }
}

extension ElevenLabsContracts2.V1.Convai.McpServers.Tools: HTTP.Interface {}

extension ElevenLabsContracts2.V1.Convai.McpServers.Tools.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/convai/mcp-servers"
        \.mcpServerId
        "tools"
        HTTP.Query.form(ElevenLabsContracts2.V1.Convai.McpServers.Tools.Request.ListQuery.self)
    }
}

extension ElevenLabsContracts2.V1.Convai.McpServers.Tools {
    public enum Request {}
}

extension ElevenLabsContracts2.V1.Convai.McpServers.Tools.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var environment: String?

        public init(environment: String? = nil) {
            self.environment = environment
        }
    }
}
