public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ConversationHistoryTranscriptToolCallIntegrationFunctionDetails: Hashable, Sendable, JSON.Coded {
        public var resolvedParameters: [String: String]

        public init(resolvedParameters: [String: String]) {
            self.resolvedParameters = resolvedParameters
        }
    }
}
