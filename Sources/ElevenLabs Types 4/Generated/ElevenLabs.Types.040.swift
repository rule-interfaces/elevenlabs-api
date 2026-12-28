public import ElevenLabs_Types_1
public import ElevenLabs_Types_2
public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CreateTicketMessageResponse: Hashable, Sendable, JSON.Coded {
        public var ticketId: String
        public var event: ElevenLabs.TicketMessageEventResponse

        public init(ticketId: String, event: ElevenLabs.TicketMessageEventResponse) {
            self.ticketId = ticketId
            self.event = event
        }
    }
}

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UpsertOrderItemResponse: Hashable, Sendable, JSON.Coded {
        public var itemId: String
        public var quote: ElevenLabs.QuoteInfo?

        public init(itemId: String, quote: ElevenLabs.QuoteInfo? = nil) {
            self.itemId = itemId
            self.quote = quote
        }
    }
}
