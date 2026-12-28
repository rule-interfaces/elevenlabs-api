public import ElevenLabs_Types_1
public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetAgentEmbedResponseModel: Hashable, Sendable, JSON.Coded {
        public var agentId: String
        public var widgetConfig: ElevenLabs.Indirect<ElevenLabs.WidgetConfigResponseModel>

        public init(agentId: String, widgetConfig: ElevenLabs.Indirect<ElevenLabs.WidgetConfigResponseModel>) {
            self.agentId = agentId
            self.widgetConfig = widgetConfig
        }
    }
}
