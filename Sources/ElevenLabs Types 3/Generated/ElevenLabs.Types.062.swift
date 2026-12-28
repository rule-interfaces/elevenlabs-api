public import ElevenLabs_Types_1
public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ListOrdersResponse: Hashable, Sendable, JSON.Coded {
        public var orders: [ElevenLabs.OrderSummary]

        public init(orders: [ElevenLabs.OrderSummary]) {
            self.orders = orders
        }
    }
}
