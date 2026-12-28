public import ElevenLabs_Types_1
public import ElevenLabs_Types_2
public import ElevenLabs_Types_3
public import ElevenLabs_Types_4
public import ElevenLabs_Types_5
public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ConversationalConfigAPIModelWorkflowOverrideOutput: Hashable, Sendable, JSON.Coded {
        public var asr: ElevenLabs.ASRConversationalConfigWorkflowOverride?
        public var turn: ElevenLabs.TurnConfigWorkflowOverride?
        public var tts: ElevenLabs.TTSConversationalConfigWorkflowOverrideOutput?
        public var conversation: ElevenLabs.ConversationConfigWorkflowOverrideOutput?
        public var languagePresets: [String: ElevenLabs.LanguagePresetOutput]?
        public var vad: ElevenLabs.VADConfigWorkflowOverride?
        public var agent: ElevenLabs.Indirect<ElevenLabs.AgentConfigAPIModelWorkflowOverrideOutput>?

        @inline(never)
        public init(
            asr: ElevenLabs.ASRConversationalConfigWorkflowOverride? = nil,
            turn: ElevenLabs.TurnConfigWorkflowOverride? = nil,
            tts: ElevenLabs.TTSConversationalConfigWorkflowOverrideOutput? = nil,
            conversation: ElevenLabs.ConversationConfigWorkflowOverrideOutput? = nil,
            languagePresets: [String: ElevenLabs.LanguagePresetOutput]? = nil,
            vad: ElevenLabs.VADConfigWorkflowOverride? = nil,
            agent: ElevenLabs.Indirect<ElevenLabs.AgentConfigAPIModelWorkflowOverrideOutput>? = nil
        ) {
            self.asr = asr
            self.turn = turn
            self.tts = tts
            self.conversation = conversation
            self.languagePresets = languagePresets
            self.vad = vad
            self.agent = agent
        }
    }
}
