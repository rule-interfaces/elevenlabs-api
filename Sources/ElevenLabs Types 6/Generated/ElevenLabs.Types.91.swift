public import ElevenLabs_Types_1
public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BuiltInToolsWorkflowOverrideOutput: Hashable, Sendable, JSON.Coded {
        public var transferToAgent: ElevenLabs.SystemToolConfigOutput?
        public var updateState: ElevenLabs.SystemToolConfigOutput?
        public var endCall: ElevenLabs.SystemToolConfigOutput?
        public var languageDetection: ElevenLabs.SystemToolConfigOutput?
        public var transferToNumber: ElevenLabs.SystemToolConfigOutput?
        public var skipTurn: ElevenLabs.SystemToolConfigOutput?
        public var playKeypadTouchTone: ElevenLabs.SystemToolConfigOutput?
        public var voicemailDetection: ElevenLabs.SystemToolConfigOutput?

        @inline(never)
        public init(
            transferToAgent: ElevenLabs.SystemToolConfigOutput? = nil,
            updateState: ElevenLabs.SystemToolConfigOutput? = nil,
            endCall: ElevenLabs.SystemToolConfigOutput? = nil,
            languageDetection: ElevenLabs.SystemToolConfigOutput? = nil,
            transferToNumber: ElevenLabs.SystemToolConfigOutput? = nil,
            skipTurn: ElevenLabs.SystemToolConfigOutput? = nil,
            playKeypadTouchTone: ElevenLabs.SystemToolConfigOutput? = nil,
            voicemailDetection: ElevenLabs.SystemToolConfigOutput? = nil
        ) {
            self.transferToAgent = transferToAgent
            self.updateState = updateState
            self.endCall = endCall
            self.languageDetection = languageDetection
            self.transferToNumber = transferToNumber
            self.skipTurn = skipTurn
            self.playKeypadTouchTone = playKeypadTouchTone
            self.voicemailDetection = voicemailDetection
        }
    }
}
