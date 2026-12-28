public import ElevenLabs_Types_1
public import ElevenLabs_Types_3
public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ResellerUpcomingPaymentsResponse: Hashable, Sendable, JSON.Coded {
        public var payments: [ElevenLabs.ResellerUpcomingPayment]

        public init(payments: [ElevenLabs.ResellerUpcomingPayment]) {
            self.payments = payments
        }
    }
}
