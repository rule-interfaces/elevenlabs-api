public import Coder
public import ElevenLabs_Types
public import ElevenLabs_Types_1
public import ElevenLabs_Types_2
public import ElevenLabs_Types_3
public import ElevenLabs_Types_5
public import Form
import Form_IETF_RFC_3339
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import IETF_RFC_3339
import IETF_RFC_9110
public import Interface
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension ElevenLabsContracts4.V1.Productions {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Orders: Orders.Interface, Sendable {
        public protocol Interface {
            var media: ElevenLabsContracts4.V1.Productions.Orders.Media { get }
            var items: ElevenLabsContracts4.V1.Productions.Orders.Items { get }
            var deliverables: ElevenLabsContracts4.V1.Productions.Orders.Deliverables { get }
            var languages: ElevenLabsContracts4.V1.Productions.Orders.Languages { get }
            func list(_ query: ElevenLabsContracts4.V1.Productions.Orders.Request.ListQuery) async throws(ElevenLabs.Failure) -> ElevenLabs.ListOrdersResponse
            func create(_ request: ElevenLabs.CreateOrderRequest) async throws(ElevenLabs.Failure) -> ElevenLabs.CreateOrderResponse
            func get(orderId: String) async throws(ElevenLabs.Failure) -> ElevenLabs.OrderResponse
            func update(orderId: String, _ request: ElevenLabsContracts4.V1.Productions.Orders.Request.Update) async throws(ElevenLabs.Failure) -> ElevenLabs.UpdateOrderResponse
            func submit(orderId: String) async throws(ElevenLabs.Failure) -> ElevenLabs.SubmitOrderResponse
        }
    }
}

extension ElevenLabsContracts4.V1.Productions.Orders: HTTP.Interface {}

extension ElevenLabsContracts4.V1.Productions.Orders.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/productions/orders"
        HTTP.Query.form(ElevenLabsContracts4.V1.Productions.Orders.Request.ListQuery.self)
    }
}

extension ElevenLabsContracts4.V1.Productions.Orders.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/productions/orders"
        HTTP.Body.json(ElevenLabs.CreateOrderRequest.self)
    }
}

extension ElevenLabsContracts4.V1.Productions.Orders.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/productions/orders"
        \.orderId
    }
}

extension ElevenLabsContracts4.V1.Productions.Orders.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "v1/productions/orders"
        \.orderId
        HTTP.Body.json(ElevenLabsContracts4.V1.Productions.Orders.Request.Update.self)
    }
}

extension ElevenLabsContracts4.V1.Productions.Orders.Submit: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/productions/orders"
        \.orderId
        "submit"
    }
}

extension ElevenLabsContracts4.V1.Productions.Orders {
    public enum Request {}
}

extension ElevenLabsContracts4.V1.Productions.Orders.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var pageSize: Int64?
        public var offset: Int64?
        public var status: [ElevenLabsContracts4.V1.Productions.Orders.Request.ListQuery.Status]?
        public var startDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var endDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(
            pageSize: Int64? = nil,
            offset: Int64? = nil,
            status: [ElevenLabsContracts4.V1.Productions.Orders.Request.ListQuery.Status]? = nil,
            startDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            endDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil
        ) {
            self.pageSize = pageSize
            self.offset = offset
            self.status = status
            self.startDate = startDate
            self.endDate = endDate
        }
    }
}

extension ElevenLabsContracts4.V1.Productions.Orders.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var request: ElevenLabs.UpdateOrderRequest

        public init(request: ElevenLabs.UpdateOrderRequest) {
            self.request = request
        }
    }
}

extension ElevenLabsContracts4.V1.Productions.Orders.Request.ListQuery.Status {
    public var description: String { rawValue }
}

extension ElevenLabsContracts4.V1.Productions.Orders.Request.ListQuery {
    public enum Status: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case open
        case submitted
        case paid
        case accepted
        case rejected
        case done
        case cancelling
        case cancelled
        case expired
        case merged
    }
}
