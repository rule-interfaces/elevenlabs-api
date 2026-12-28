public import ElevenLabs_Types_1
public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ListWhatsAppAccountsResponse: Hashable, Sendable, JSON.Coded {
        public var items: [ElevenLabs.GetWhatsAppAccountResponse]

        public init(items: [ElevenLabs.GetWhatsAppAccountResponse]) {
            self.items = items
        }
    }
}
