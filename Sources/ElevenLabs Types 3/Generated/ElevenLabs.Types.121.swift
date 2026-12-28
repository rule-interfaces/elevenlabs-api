public import ElevenLabs_Types_1
public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ConversationHistoryMultivoiceMessageModel: Hashable, Sendable, JSON.Coded {
        public var parts: [ElevenLabs.ConversationHistoryMultivoiceMessagePartModel]

        public init(parts: [ElevenLabs.ConversationHistoryMultivoiceMessagePartModel]) {
            self.parts = parts
        }
    }
}
