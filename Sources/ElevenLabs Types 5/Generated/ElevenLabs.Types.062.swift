public import ElevenLabs_Types_1
public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UpsertOrderItemRequest: Hashable, Sendable, JSON.Coded {
        public var item: ElevenLabs.OrderItemRequestInput
        public var itemId: String?

        public init(item: ElevenLabs.OrderItemRequestInput, itemId: String? = nil) {
            self.item = item
            self.itemId = itemId
        }
    }
}
