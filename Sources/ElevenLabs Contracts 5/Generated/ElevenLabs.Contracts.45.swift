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
public import JSON
public import JSON_Macros

extension ElevenLabsContracts5.V1.Reception.Reseller {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct BulkOperations: BulkOperations.Interface, Sendable {
        public protocol Interface {
            func list(_ query: ElevenLabsContracts5.V1.Reception.Reseller.BulkOperations.Request.ListQuery) async throws(ElevenLabs.Failure) -> ElevenLabs.BulkOperationsResponse
            func create(_ request: ElevenLabsContracts5.V1.Reception.Reseller.BulkOperations.Request.Create) async throws(ElevenLabs.Failure) -> ElevenLabs.BulkOperationResponse
            func get(batchId: String) async throws(ElevenLabs.Failure) -> ElevenLabs.BulkOperationResponse
        }
    }
}

extension ElevenLabsContracts5.V1.Reception.Reseller.BulkOperations: HTTP.Interface {}

extension ElevenLabsContracts5.V1.Reception.Reseller.BulkOperations.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/reception/reseller/bulk-operations"
        HTTP.Query.form(ElevenLabsContracts5.V1.Reception.Reseller.BulkOperations.Request.ListQuery.self)
    }
}

extension ElevenLabsContracts5.V1.Reception.Reseller.BulkOperations.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/reception/reseller/bulk-operations"
        HTTP.Body.json(ElevenLabsContracts5.V1.Reception.Reseller.BulkOperations.Request.Create.self)
    }
}

extension ElevenLabsContracts5.V1.Reception.Reseller.BulkOperations.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/reception/reseller/bulk-operations"
        \.batchId
    }
}

extension ElevenLabsContracts5.V1.Reception.Reseller.BulkOperations {
    public enum Request {}
}

extension ElevenLabsContracts5.V1.Reception.Reseller.BulkOperations.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var cursor: String?
        public var pageSize: Int64?

        public init(cursor: String? = nil, pageSize: Int64? = nil) {
            self.cursor = cursor
            self.pageSize = pageSize
        }
    }
}

extension ElevenLabsContracts5.V1.Reception.Reseller.BulkOperations.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var operation: String
        public var idempotencyKey: String
        public var rows: [JSON]

        public init(operation: String, idempotencyKey: String, rows: [JSON]) {
            self.operation = operation
            self.idempotencyKey = idempotencyKey
            self.rows = rows
        }
    }
}
