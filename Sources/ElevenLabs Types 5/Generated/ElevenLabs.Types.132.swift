public import ElevenLabs_Types_1
public import ElevenLabs_Types_2
public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OrderItemInfo: Hashable, Sendable, JSON.Coded {
        public var itemId: String
        public var item: ElevenLabs.OrderItemRequestOutput
        public var quote: ElevenLabs.QuoteInfo?

        public init(itemId: String, item: ElevenLabs.OrderItemRequestOutput, quote: ElevenLabs.QuoteInfo? = nil) {
            self.itemId = itemId
            self.item = item
            self.quote = quote
        }
    }
}
