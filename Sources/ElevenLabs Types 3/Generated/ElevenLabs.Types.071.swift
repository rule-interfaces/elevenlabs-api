public import ElevenLabs_Types_1
public import ElevenLabs_Types_2
public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ResellerInvoicesResponse: Hashable, Sendable, JSON.Coded {
        public var invoices: [ElevenLabs.ResellerInvoiceSummary]
        public var nextCursor: String?
        public var hasMore: Bool?

        public init(invoices: [ElevenLabs.ResellerInvoiceSummary], nextCursor: String? = nil, hasMore: Bool? = nil) {
            self.invoices = invoices
            self.nextCursor = nextCursor
            self.hasMore = hasMore
        }
    }
}
