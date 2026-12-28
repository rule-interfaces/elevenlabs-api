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

extension ElevenLabsContracts2.V1.Convai.AnalysisItems {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Versions: Versions.Interface, Sendable {
        public protocol Interface {
            func list(
                analysisItemId: String,
                _ query: ElevenLabsContracts2.V1.Convai.AnalysisItems.Versions.Request.ListQuery
            ) async throws(ElevenLabs.Failure) -> ElevenLabs.AnalysisItemVersionsResponseModel
        }
    }
}

extension ElevenLabsContracts2.V1.Convai.AnalysisItems.Versions: HTTP.Interface {}

extension ElevenLabsContracts2.V1.Convai.AnalysisItems.Versions.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/convai/analysis-items"
        \.analysisItemId
        "versions"
        HTTP.Query.form(ElevenLabsContracts2.V1.Convai.AnalysisItems.Versions.Request.ListQuery.self)
    }
}

extension ElevenLabsContracts2.V1.Convai.AnalysisItems.Versions {
    public enum Request {}
}

extension ElevenLabsContracts2.V1.Convai.AnalysisItems.Versions.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var pageSize: Int64?
        public var cursor: String?

        public init(pageSize: Int64? = nil, cursor: String? = nil) {
            self.pageSize = pageSize
            self.cursor = cursor
        }
    }
}
