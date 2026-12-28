public import ElevenLabs_Types
public import ElevenLabs_Types_3
public import Form
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
import JSON

extension ElevenLabsContracts2.V1.Convai.AnalysisItems {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct DependentAgents: DependentAgents.Interface, Sendable {
        public protocol Interface {
            func get(
                analysisItemId: String,
                _ query: ElevenLabsContracts2.V1.Convai.AnalysisItems.DependentAgents.Request.GetQuery
            ) async throws(ElevenLabs.Failure) -> ElevenLabs.GetAnalysisItemDependentAgentsResponseModel
        }
    }
}

extension ElevenLabsContracts2.V1.Convai.AnalysisItems.DependentAgents: HTTP.Interface {}

extension ElevenLabsContracts2.V1.Convai.AnalysisItems.DependentAgents.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/convai/analysis-items"
        \.analysisItemId
        "dependent-agents"
        HTTP.Query.form(ElevenLabsContracts2.V1.Convai.AnalysisItems.DependentAgents.Request.GetQuery.self)
    }
}

extension ElevenLabsContracts2.V1.Convai.AnalysisItems.DependentAgents {
    public enum Request {}
}

extension ElevenLabsContracts2.V1.Convai.AnalysisItems.DependentAgents.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var pageSize: Int64?
        public var cursor: String?

        public init(pageSize: Int64? = nil, cursor: String? = nil) {
            self.pageSize = pageSize
            self.cursor = cursor
        }
    }
}
