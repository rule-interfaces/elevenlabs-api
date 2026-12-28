public import ElevenLabs_Types_1
public import ElevenLabs_Types_3
public import ElevenLabs_Types_4
public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ConversationConfigClientOverrideOutput: Hashable, Sendable, JSON.Coded {
        public var asr: ElevenLabs.ASRConversationalConfigOverride?
        public var turn: ElevenLabs.TurnConfigOverride?
        public var tts: ElevenLabs.TTSConversationalConfigOverride?
        public var conversation: ElevenLabs.ConversationConfigOverride?
        public var agent: ElevenLabs.AgentConfigOverrideOutput?

        public init(
            asr: ElevenLabs.ASRConversationalConfigOverride? = nil,
            turn: ElevenLabs.TurnConfigOverride? = nil,
            tts: ElevenLabs.TTSConversationalConfigOverride? = nil,
            conversation: ElevenLabs.ConversationConfigOverride? = nil,
            agent: ElevenLabs.AgentConfigOverrideOutput? = nil
        ) {
            self.asr = asr
            self.turn = turn
            self.tts = tts
            self.conversation = conversation
            self.agent = agent
        }
    }
}
