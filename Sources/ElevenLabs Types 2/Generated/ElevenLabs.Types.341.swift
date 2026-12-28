public import ElevenLabs_Types_1
public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SoftTimeoutConfigWorkflowOverride: Hashable, Sendable, JSON.Coded {
        public var timeoutSeconds: Double?
        public var message: String?
        public var additionalSoftTimeoutMessages: [String]?
        public var useLlmGeneratedMessage: Bool?
        public var randomizeFillers: Bool?
        public var maxSoftTimeoutsPerGeneration: Int64?
        public var pauseAfterFiller: Bool?
        public var llmGeneratedMessagePromptOverride: String?
        public var disableUntilFirstUserMessage: Bool?

        public init(
            timeoutSeconds: Double? = nil,
            message: String? = nil,
            additionalSoftTimeoutMessages: [String]? = nil,
            useLlmGeneratedMessage: Bool? = nil,
            randomizeFillers: Bool? = nil,
            maxSoftTimeoutsPerGeneration: Int64? = nil,
            pauseAfterFiller: Bool? = nil,
            llmGeneratedMessagePromptOverride: String? = nil,
            disableUntilFirstUserMessage: Bool? = nil
        ) {
            self.timeoutSeconds = timeoutSeconds
            self.message = message
            self.additionalSoftTimeoutMessages = additionalSoftTimeoutMessages
            self.useLlmGeneratedMessage = useLlmGeneratedMessage
            self.randomizeFillers = randomizeFillers
            self.maxSoftTimeoutsPerGeneration = maxSoftTimeoutsPerGeneration
            self.pauseAfterFiller = pauseAfterFiller
            self.llmGeneratedMessagePromptOverride = llmGeneratedMessagePromptOverride
            self.disableUntilFirstUserMessage = disableUntilFirstUserMessage
        }
    }
}
