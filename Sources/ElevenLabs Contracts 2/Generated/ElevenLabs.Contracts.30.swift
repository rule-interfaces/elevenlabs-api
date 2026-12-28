public import ElevenLabs_Types
public import ElevenLabs_Types_5
public import Form
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
import JSON

extension ElevenLabsContracts2.V1.Convai.Tools {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Executions: Executions.Interface, Sendable {
        public protocol Interface {
            func list(toolId: String, _ query: ElevenLabsContracts2.V1.Convai.Tools.Executions.Request.ListQuery) async throws(ElevenLabs.Failure) -> ElevenLabs.GetToolExecutionsPageResponseModel
        }
    }
}

extension ElevenLabsContracts2.V1.Convai.Tools.Executions: HTTP.Interface {}

extension ElevenLabsContracts2.V1.Convai.Tools.Executions.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/convai/tools"
        \.toolId
        "executions"
        HTTP.Query.form(ElevenLabsContracts2.V1.Convai.Tools.Executions.Request.ListQuery.self)
    }
}

extension ElevenLabsContracts2.V1.Convai.Tools.Executions {
    public enum Request {}
}

extension ElevenLabsContracts2.V1.Convai.Tools.Executions.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var cursor: String?
        public var pageSize: Int64?
        public var isError: Bool?
        public var agentId: String?
        public var branchId: String?
        public var startTime: Double?
        public var endTime: Double?

        public init(cursor: String? = nil, pageSize: Int64? = nil, isError: Bool? = nil, agentId: String? = nil, branchId: String? = nil, startTime: Double? = nil, endTime: Double? = nil) {
            self.cursor = cursor
            self.pageSize = pageSize
            self.isError = isError
            self.agentId = agentId
            self.branchId = branchId
            self.startTime = startTime
            self.endTime = endTime
        }
    }
}
