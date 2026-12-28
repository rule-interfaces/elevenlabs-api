public import ElevenLabs_Types_1
public import ElevenLabs_Types_2
public import ElevenLabs_Types_3
public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ConversationChargingCommonModel: Hashable, Sendable, JSON.Coded {
        public var devDiscount: Bool?
        public var isBurst: Bool?
        public var tier: String?
        public var llmUsage: ElevenLabs.LLMCategoryUsage?
        public var llmPrice: Double?
        public var llmCharge: Int64?
        public var callCharge: Int64?
        public var platformCharge: Int64?
        public var platformUsage: ElevenLabs.PlatformUsage?
        public var platformPrice: Double?
        public var freeMinutesConsumed: Double?
        public var freeLlmDollarsConsumed: Double?
        public var ttsUsage: ElevenLabs.ConversationTTSUsageModel?
        public var asrUsage: ElevenLabs.ConversationASRUsageModel?
        public var analysis: ElevenLabs.AnalysisCharging?
        public var voiceSurchargeCharge: Int64?

        public init(
            devDiscount: Bool? = nil,
            isBurst: Bool? = nil,
            tier: String? = nil,
            llmUsage: ElevenLabs.LLMCategoryUsage? = nil,
            llmPrice: Double? = nil,
            llmCharge: Int64? = nil,
            callCharge: Int64? = nil,
            platformCharge: Int64? = nil,
            platformUsage: ElevenLabs.PlatformUsage? = nil,
            platformPrice: Double? = nil,
            freeMinutesConsumed: Double? = nil,
            freeLlmDollarsConsumed: Double? = nil,
            ttsUsage: ElevenLabs.ConversationTTSUsageModel? = nil,
            asrUsage: ElevenLabs.ConversationASRUsageModel? = nil,
            analysis: ElevenLabs.AnalysisCharging? = nil,
            voiceSurchargeCharge: Int64? = nil
        ) {
            self.devDiscount = devDiscount
            self.isBurst = isBurst
            self.tier = tier
            self.llmUsage = llmUsage
            self.llmPrice = llmPrice
            self.llmCharge = llmCharge
            self.callCharge = callCharge
            self.platformCharge = platformCharge
            self.platformUsage = platformUsage
            self.platformPrice = platformPrice
            self.freeMinutesConsumed = freeMinutesConsumed
            self.freeLlmDollarsConsumed = freeLlmDollarsConsumed
            self.ttsUsage = ttsUsage
            self.asrUsage = asrUsage
            self.analysis = analysis
            self.voiceSurchargeCharge = voiceSurchargeCharge
        }
    }
}
