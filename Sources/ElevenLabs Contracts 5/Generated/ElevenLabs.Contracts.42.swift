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

extension ElevenLabsContracts5.V1.Reception.Reseller.Billing {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Invoices: Invoices.Interface, Sendable {
        public protocol Interface {
            func list(_ query: ElevenLabsContracts5.V1.Reception.Reseller.Billing.Invoices.Request.ListQuery) async throws(ElevenLabs.Failure) -> ElevenLabs.ResellerInvoicesResponse
            func get(invoiceId: String) async throws(ElevenLabs.Failure) -> ElevenLabs.ResellerInvoiceDetail
        }
    }
}

extension ElevenLabsContracts5.V1.Reception.Reseller.Billing.Invoices: HTTP.Interface {}

extension ElevenLabsContracts5.V1.Reception.Reseller.Billing.Invoices.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/reception/reseller/billing/invoices"
        HTTP.Query.form(ElevenLabsContracts5.V1.Reception.Reseller.Billing.Invoices.Request.ListQuery.self)
    }
}

extension ElevenLabsContracts5.V1.Reception.Reseller.Billing.Invoices.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/reception/reseller/billing/invoices"
        \.invoiceId
    }
}

extension ElevenLabsContracts5.V1.Reception.Reseller.Billing.Invoices {
    public enum Request {}
}

extension ElevenLabsContracts5.V1.Reception.Reseller.Billing.Invoices.Request {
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
