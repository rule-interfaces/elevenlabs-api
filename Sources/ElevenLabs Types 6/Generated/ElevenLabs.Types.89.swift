public import ElevenLabs_Types_1
public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BuiltInToolsWorkflowOverrideInput: Hashable, Sendable, JSON.Coded {
        public var transferToAgent: ElevenLabs.SystemToolConfigInput?
        public var updateState: ElevenLabs.SystemToolConfigInput?
        public var endCall: ElevenLabs.SystemToolConfigInput?
        public var languageDetection: ElevenLabs.SystemToolConfigInput?
        public var transferToNumber: ElevenLabs.SystemToolConfigInput?
        public var skipTurn: ElevenLabs.SystemToolConfigInput?
        public var playKeypadTouchTone: ElevenLabs.SystemToolConfigInput?
        public var voicemailDetection: ElevenLabs.SystemToolConfigInput?

        @inline(never)
        public init(
            transferToAgent: ElevenLabs.SystemToolConfigInput? = nil,
            updateState: ElevenLabs.SystemToolConfigInput? = nil,
            endCall: ElevenLabs.SystemToolConfigInput? = nil,
            languageDetection: ElevenLabs.SystemToolConfigInput? = nil,
            transferToNumber: ElevenLabs.SystemToolConfigInput? = nil,
            skipTurn: ElevenLabs.SystemToolConfigInput? = nil,
            playKeypadTouchTone: ElevenLabs.SystemToolConfigInput? = nil,
            voicemailDetection: ElevenLabs.SystemToolConfigInput? = nil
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
