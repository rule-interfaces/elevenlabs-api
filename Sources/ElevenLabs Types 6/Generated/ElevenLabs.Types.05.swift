public import ElevenLabs_Types_1
public import ElevenLabs_Types_2
public import ElevenLabs_Types_3
public import ElevenLabs_Types_4
public import ElevenLabs_Types_5
public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ConversationalConfigAPIModelInput: Hashable, Sendable, JSON.Coded {
        public var asr: ElevenLabs.ASRConversationalConfig?
        public var turn: ElevenLabs.TurnConfig?
        public var tts: ElevenLabs.TTSConversationalConfigInput?
        public var conversation: ElevenLabs.ConversationConfigInput?
        public var languagePresets: [String: ElevenLabs.LanguagePresetInput]?
        public var vad: ElevenLabs.VADConfig?
        public var agent: ElevenLabs.Indirect<ElevenLabs.AgentConfigAPIModelInput>?

        @inline(never)
        public init(
            asr: ElevenLabs.ASRConversationalConfig? = nil,
            turn: ElevenLabs.TurnConfig? = nil,
            tts: ElevenLabs.TTSConversationalConfigInput? = nil,
            conversation: ElevenLabs.ConversationConfigInput? = nil,
            languagePresets: [String: ElevenLabs.LanguagePresetInput]? = nil,
            vad: ElevenLabs.VADConfig? = nil,
            agent: ElevenLabs.Indirect<ElevenLabs.AgentConfigAPIModelInput>? = nil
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
