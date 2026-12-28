public import Coder
public import ElevenLabs_Calls_1
public import ElevenLabs_Contracts_4
public import ElevenLabs_Types
public import ElevenLabs_Types_1
public import ElevenLabs_Types_3
public import IETF_RFC_3339

extension ElevenLabs.Path.V1.Productions {
    public struct Orders: Sendable {
        package let contract: ElevenLabsContracts.API
    }
}

extension ElevenLabs.Path.V1.Productions {
    public var orders: ElevenLabs.Path.V1.Productions.Orders { .init(contract: contract) }
}

extension ElevenLabs.Path.V1.Productions.Orders {
    public func list(
        pageSize: Int64? = nil,
        offset: Int64? = nil,
        status: [ElevenLabsContracts4.V1.Productions.Orders.Request.ListQuery.Status]? = nil,
        startDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        endDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil
    ) async throws(ElevenLabs.Failure) -> ElevenLabs.ListOrdersResponse {
        try await self.contract.v1.productions.orders.list(
            ElevenLabsContracts4.V1.Productions.Orders.Request.ListQuery(pageSize: pageSize, offset: offset, status: status, startDate: startDate, endDate: endDate)
        )
    }

    public func create(_ request: ElevenLabs.CreateOrderRequest) async throws(ElevenLabs.Failure) -> ElevenLabs.CreateOrderResponse { try await self.contract.v1.productions.orders.create(request) }
}
