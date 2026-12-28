public import ElevenLabs_Types_1
public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ConversationTurnMetrics: Hashable, Sendable, JSON.Coded {
        public var metrics: [String: ElevenLabs.MetricRecord]?
        public var convaiAsrProvider: String?
        public var convaiTtsModel: String?
        public var convaiTtsCascade: String?
        public var voiceId: String?
        public var language: String?

        public init(
            metrics: [String: ElevenLabs.MetricRecord]? = nil,
            convaiAsrProvider: String? = nil,
            convaiTtsModel: String? = nil,
            convaiTtsCascade: String? = nil,
            voiceId: String? = nil,
            language: String? = nil
        ) {
            self.metrics = metrics
            self.convaiAsrProvider = convaiAsrProvider
            self.convaiTtsModel = convaiTtsModel
            self.convaiTtsCascade = convaiTtsCascade
            self.voiceId = voiceId
            self.language = language
        }
    }
}
