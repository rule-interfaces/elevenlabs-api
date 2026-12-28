public import ElevenLabs_Types
public import ElevenLabs_Types_4
public import ElevenLabs_Types_5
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

extension ElevenLabsContracts5.V1.Flows.Templates {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Runs: Runs.Interface, Sendable {
        public protocol Interface {
            func list(templateId: String, _ query: ElevenLabsContracts5.V1.Flows.Templates.Runs.Request.ListQuery) async throws(ElevenLabs.Failure) -> ElevenLabs.TemplateRunListResponse
            func create(templateId: String, _ request: ElevenLabsContracts5.V1.Flows.Templates.Runs.Request.Create) async throws(ElevenLabs.Failure) -> ElevenLabs.TemplateRunResponse
            func get(templateId: String, runId: String) async throws(ElevenLabs.Failure) -> ElevenLabs.TemplateRunResponse
        }
    }
}

extension ElevenLabsContracts5.V1.Flows.Templates.Runs: HTTP.Interface {}

extension ElevenLabsContracts5.V1.Flows.Templates.Runs.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/flows/templates"
        \.templateId
        "runs"
        HTTP.Query.form(ElevenLabsContracts5.V1.Flows.Templates.Runs.Request.ListQuery.self)
    }
}

extension ElevenLabsContracts5.V1.Flows.Templates.Runs.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/flows/templates"
        \.templateId
        "runs"
        HTTP.Body.json(ElevenLabsContracts5.V1.Flows.Templates.Runs.Request.Create.self)
    }
}

extension ElevenLabsContracts5.V1.Flows.Templates.Runs.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/flows/templates"
        \.templateId
        "runs"
        \.runId
    }
}

extension ElevenLabsContracts5.V1.Flows.Templates.Runs {
    public enum Request {}
}

extension ElevenLabsContracts5.V1.Flows.Templates.Runs.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var cursor: String?
        public var pageSize: Int64?
        public var versionId: String?

        public init(cursor: String? = nil, pageSize: Int64? = nil, versionId: String? = nil) {
            self.cursor = cursor
            self.pageSize = pageSize
            self.versionId = versionId
        }
    }
}

extension ElevenLabsContracts5.V1.Flows.Templates.Runs.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var inputs: [String: ElevenLabs.TemplateRunInput]
        public var versionId: String?
        public var webhook: ElevenLabs.WebhookTarget?

        public init(inputs: [String: ElevenLabs.TemplateRunInput], versionId: String? = nil, webhook: ElevenLabs.WebhookTarget? = nil) {
            self.inputs = inputs
            self.versionId = versionId
            self.webhook = webhook
        }
    }
}
