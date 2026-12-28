public import ElevenLabs_Types
public import Form
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
import JSON

extension ElevenLabsContracts1.V1.Convai.Agents.Branches {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct RebasePreview: RebasePreview.Interface, Sendable {
        public protocol Interface {
            func get(
                agentId: String,
                branchId: String,
                _ query: ElevenLabsContracts1.V1.Convai.Agents.Branches.RebasePreview.Request.GetQuery
            ) async throws(ElevenLabs.Failure) -> ElevenLabs.MergePreviewResponseModel
        }
    }
}

extension ElevenLabsContracts1.V1.Convai.Agents.Branches.RebasePreview: HTTP.Interface {}

extension ElevenLabsContracts1.V1.Convai.Agents.Branches.RebasePreview.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/convai/agents"
        \.agentId
        "branches"
        \.branchId
        "rebase-preview"
        HTTP.Query.form(ElevenLabsContracts1.V1.Convai.Agents.Branches.RebasePreview.Request.GetQuery.self)
    }
}

extension ElevenLabsContracts1.V1.Convai.Agents.Branches.RebasePreview {
    public enum Request {}
}

extension ElevenLabsContracts1.V1.Convai.Agents.Branches.RebasePreview.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var sourceBranchId: String?
        public var includeProcedureGeneratedWorkflowElements: Bool?

        public init(sourceBranchId: String? = nil, includeProcedureGeneratedWorkflowElements: Bool? = nil) {
            self.sourceBranchId = sourceBranchId
            self.includeProcedureGeneratedWorkflowElements = includeProcedureGeneratedWorkflowElements
        }
    }
}
