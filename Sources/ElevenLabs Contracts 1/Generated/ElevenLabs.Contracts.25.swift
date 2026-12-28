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
    public struct MergePreview: MergePreview.Interface, Sendable {
        public protocol Interface {
            func get(
                agentId: String,
                sourceBranchId: String,
                _ query: ElevenLabsContracts1.V1.Convai.Agents.Branches.MergePreview.Request.GetQuery
            ) async throws(ElevenLabs.Failure) -> ElevenLabs.MergePreviewResponseModel
        }
    }
}

extension ElevenLabsContracts1.V1.Convai.Agents.Branches.MergePreview: HTTP.Interface {}

extension ElevenLabsContracts1.V1.Convai.Agents.Branches.MergePreview.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/convai/agents"
        \.agentId
        "branches"
        \.sourceBranchId
        "merge-preview"
        HTTP.Query.form(ElevenLabsContracts1.V1.Convai.Agents.Branches.MergePreview.Request.GetQuery.self)
    }
}

extension ElevenLabsContracts1.V1.Convai.Agents.Branches.MergePreview {
    public enum Request {}
}

extension ElevenLabsContracts1.V1.Convai.Agents.Branches.MergePreview.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var targetBranchId: String
        public var force: Bool?
        public var includeProcedureGeneratedWorkflowElements: Bool?

        public init(targetBranchId: String, force: Bool? = nil, includeProcedureGeneratedWorkflowElements: Bool? = nil) {
            self.targetBranchId = targetBranchId
            self.force = force
            self.includeProcedureGeneratedWorkflowElements = includeProcedureGeneratedWorkflowElements
        }
    }
}
