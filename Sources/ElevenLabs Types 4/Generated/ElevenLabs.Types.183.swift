public import ElevenLabs_Types_1
public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct WorkflowFeaturesUsageCommonModel: Hashable, Sendable, JSON.Coded {
        public var enabled: Bool?
        public var toolNode: ElevenLabs.FeatureStatusCommonModel?
        public var standaloneAgentNode: ElevenLabs.FeatureStatusCommonModel?
        public var phoneNumberNode: ElevenLabs.FeatureStatusCommonModel?
        public var endNode: ElevenLabs.FeatureStatusCommonModel?
        public var overrideAgentNode: ElevenLabs.FeatureStatusCommonModel?

        public init(
            enabled: Bool? = nil,
            toolNode: ElevenLabs.FeatureStatusCommonModel? = nil,
            standaloneAgentNode: ElevenLabs.FeatureStatusCommonModel? = nil,
            phoneNumberNode: ElevenLabs.FeatureStatusCommonModel? = nil,
            endNode: ElevenLabs.FeatureStatusCommonModel? = nil,
            overrideAgentNode: ElevenLabs.FeatureStatusCommonModel? = nil
        ) {
            self.enabled = enabled
            self.toolNode = toolNode
            self.standaloneAgentNode = standaloneAgentNode
            self.phoneNumberNode = phoneNumberNode
            self.endNode = endNode
            self.overrideAgentNode = overrideAgentNode
        }
    }
}
