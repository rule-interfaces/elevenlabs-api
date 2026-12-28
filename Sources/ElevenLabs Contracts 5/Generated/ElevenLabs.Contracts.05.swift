public import ElevenLabs_Types
public import ElevenLabs_Types_6
public import Form
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
import JSON

extension ElevenLabsContracts5.V1.Flows {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Templates: Templates.Interface, Sendable {
        public protocol Interface {
            var runs: ElevenLabsContracts5.V1.Flows.Templates.Runs { get }
            func list(_ query: ElevenLabsContracts5.V1.Flows.Templates.Request.ListQuery) async throws(ElevenLabs.Failure) -> ElevenLabs.TemplateListResponse
            func get(templateId: String, _ query: ElevenLabsContracts5.V1.Flows.Templates.Request.GetQuery) async throws(ElevenLabs.Failure) -> ElevenLabs.TemplateSummary
        }
    }
}

extension ElevenLabsContracts5.V1.Flows.Templates: HTTP.Interface {}

extension ElevenLabsContracts5.V1.Flows.Templates.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/flows/templates"
        HTTP.Query.form(ElevenLabsContracts5.V1.Flows.Templates.Request.ListQuery.self)
    }
}

extension ElevenLabsContracts5.V1.Flows.Templates.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/flows/templates"
        \.templateId
        HTTP.Query.form(ElevenLabsContracts5.V1.Flows.Templates.Request.GetQuery.self)
    }
}

extension ElevenLabsContracts5.V1.Flows.Templates {
    public enum Request {}
}

extension ElevenLabsContracts5.V1.Flows.Templates.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var cursor: String?
        public var pageSize: Int64?
        public var versionsPerTemplate: Int64?
        public var search: String?

        public init(cursor: String? = nil, pageSize: Int64? = nil, versionsPerTemplate: Int64? = nil, search: String? = nil) {
            self.cursor = cursor
            self.pageSize = pageSize
            self.versionsPerTemplate = versionsPerTemplate
            self.search = search
        }
    }
}

extension ElevenLabsContracts5.V1.Flows.Templates.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var versionsPerTemplate: Int64?

        public init(versionsPerTemplate: Int64? = nil) {
            self.versionsPerTemplate = versionsPerTemplate
        }
    }
}
