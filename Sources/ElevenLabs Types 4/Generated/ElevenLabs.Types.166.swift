public import ElevenLabs_Types_1
public import ElevenLabs_Types_2
public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ConversationConfigClientOverrideConfigOutput: Hashable, Sendable, JSON.Coded {
        public var asr: ElevenLabs.ASRConversationalConfigOverrideConfig?
        public var turn: ElevenLabs.TurnConfigOverrideConfig?
        public var tts: ElevenLabs.TTSConversationalConfigOverrideConfig?
        public var conversation: ElevenLabs.ConversationConfigOverrideConfig?
        public var agent: ElevenLabs.AgentConfigOverrideConfig?

        public init(
            asr: ElevenLabs.ASRConversationalConfigOverrideConfig? = nil,
            turn: ElevenLabs.TurnConfigOverrideConfig? = nil,
            tts: ElevenLabs.TTSConversationalConfigOverrideConfig? = nil,
            conversation: ElevenLabs.ConversationConfigOverrideConfig? = nil,
            agent: ElevenLabs.AgentConfigOverrideConfig? = nil
        ) {
            self.asr = asr
            self.turn = turn
            self.tts = tts
            self.conversation = conversation
            self.agent = agent
        }
    }
}
