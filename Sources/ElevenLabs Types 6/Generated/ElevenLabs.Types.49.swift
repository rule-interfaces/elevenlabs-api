public import ElevenLabs_Types_1
public import ElevenLabs_Types_2
public import ElevenLabs_Types_3
public import ElevenLabs_Types_4
public import ElevenLabs_Types_5
public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ConversationalConfigAPIModelOutput: Hashable, Sendable, JSON.Coded {
        public var asr: ElevenLabs.ASRConversationalConfig?
        public var turn: ElevenLabs.TurnConfig?
        public var tts: ElevenLabs.TTSConversationalConfigOutput?
        public var conversation: ElevenLabs.ConversationConfigOutput?
        public var languagePresets: [String: ElevenLabs.LanguagePresetOutput]?
        public var vad: ElevenLabs.VADConfig?
        public var agent: ElevenLabs.Indirect<ElevenLabs.AgentConfigAPIModelOutput>?

        @inline(never)
        public init(
            asr: ElevenLabs.ASRConversationalConfig? = nil,
            turn: ElevenLabs.TurnConfig? = nil,
            tts: ElevenLabs.TTSConversationalConfigOutput? = nil,
            conversation: ElevenLabs.ConversationConfigOutput? = nil,
            languagePresets: [String: ElevenLabs.LanguagePresetOutput]? = nil,
            vad: ElevenLabs.VADConfig? = nil,
            agent: ElevenLabs.Indirect<ElevenLabs.AgentConfigAPIModelOutput>? = nil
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
