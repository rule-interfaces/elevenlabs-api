public import ElevenLabs_Types_1
public import ElevenLabs_Types_2
public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FeaturesUsageCommonModel: Hashable, Sendable, JSON.Coded {
        public var languageDetection: ElevenLabs.FeatureStatusCommonModel?
        public var transferToAgent: ElevenLabs.FeatureStatusCommonModel?
        public var transferToNumber: ElevenLabs.FeatureStatusCommonModel?
        public var multivoice: ElevenLabs.FeatureStatusCommonModel?
        public var dtmfTones: ElevenLabs.FeatureStatusCommonModel?
        public var externalMcpServers: ElevenLabs.FeatureStatusCommonModel?
        public var piiZrmWorkspace: Bool?
        public var piiZrmAgent: Bool?
        public var toolDynamicVariableUpdates: ElevenLabs.FeatureStatusCommonModel?
        public var isLivekit: Bool?
        public var voicemailDetection: ElevenLabs.FeatureStatusCommonModel?
        public var dtmfInput: ElevenLabs.FeatureStatusCommonModel?
        public var workflow: ElevenLabs.WorkflowFeaturesUsageCommonModel?
        public var agentTesting: ElevenLabs.TestsFeatureUsageCommonModel?
        public var versioning: ElevenLabs.FeatureStatusCommonModel?
        public var fileInput: ElevenLabs.FeatureStatusCommonModel?
        public var freeformProcedure: ElevenLabs.FeatureStatusCommonModel?
        public var structuredProcedure: ElevenLabs.FeatureStatusCommonModel?

        public init(
            languageDetection: ElevenLabs.FeatureStatusCommonModel? = nil,
            transferToAgent: ElevenLabs.FeatureStatusCommonModel? = nil,
            transferToNumber: ElevenLabs.FeatureStatusCommonModel? = nil,
            multivoice: ElevenLabs.FeatureStatusCommonModel? = nil,
            dtmfTones: ElevenLabs.FeatureStatusCommonModel? = nil,
            externalMcpServers: ElevenLabs.FeatureStatusCommonModel? = nil,
            piiZrmWorkspace: Bool? = nil,
            piiZrmAgent: Bool? = nil,
            toolDynamicVariableUpdates: ElevenLabs.FeatureStatusCommonModel? = nil,
            isLivekit: Bool? = nil,
            voicemailDetection: ElevenLabs.FeatureStatusCommonModel? = nil,
            dtmfInput: ElevenLabs.FeatureStatusCommonModel? = nil,
            workflow: ElevenLabs.WorkflowFeaturesUsageCommonModel? = nil,
            agentTesting: ElevenLabs.TestsFeatureUsageCommonModel? = nil,
            versioning: ElevenLabs.FeatureStatusCommonModel? = nil,
            fileInput: ElevenLabs.FeatureStatusCommonModel? = nil,
            freeformProcedure: ElevenLabs.FeatureStatusCommonModel? = nil,
            structuredProcedure: ElevenLabs.FeatureStatusCommonModel? = nil
        ) {
            self.languageDetection = languageDetection
            self.transferToAgent = transferToAgent
            self.transferToNumber = transferToNumber
            self.multivoice = multivoice
            self.dtmfTones = dtmfTones
            self.externalMcpServers = externalMcpServers
            self.piiZrmWorkspace = piiZrmWorkspace
            self.piiZrmAgent = piiZrmAgent
            self.toolDynamicVariableUpdates = toolDynamicVariableUpdates
            self.isLivekit = isLivekit
            self.voicemailDetection = voicemailDetection
            self.dtmfInput = dtmfInput
            self.workflow = workflow
            self.agentTesting = agentTesting
            self.versioning = versioning
            self.fileInput = fileInput
            self.freeformProcedure = freeformProcedure
            self.structuredProcedure = structuredProcedure
        }
    }
}
