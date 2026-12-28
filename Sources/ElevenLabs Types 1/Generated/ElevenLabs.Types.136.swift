import Coder_Macros
public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PlayDTMFToolConfig: Hashable, Sendable, JSON.Coded {
        @Absent(ElevenLabs.PlayDTMFToolConfig.SystemToolType.playKeypadTouchTone)
        public let systemToolType: ElevenLabs.PlayDTMFToolConfig.SystemToolType
        public var useOutOfBandDtmf: Bool?
        public var suppressTurnAfterDtmf: Bool?

        public init(useOutOfBandDtmf: Bool? = nil, suppressTurnAfterDtmf: Bool? = nil) {
            self.useOutOfBandDtmf = useOutOfBandDtmf
            self.suppressTurnAfterDtmf = suppressTurnAfterDtmf
            self.systemToolType = .playKeypadTouchTone
        }

        private init(systemToolType: ElevenLabs.PlayDTMFToolConfig.SystemToolType, useOutOfBandDtmf: Bool?, suppressTurnAfterDtmf: Bool?) {
            self.systemToolType = systemToolType
            self.useOutOfBandDtmf = useOutOfBandDtmf
            self.suppressTurnAfterDtmf = suppressTurnAfterDtmf
        }
    }
}

extension ElevenLabs.PlayDTMFToolConfig.SystemToolType {
    public var description: String { rawValue }
}

extension ElevenLabs.PlayDTMFToolConfig {
    public enum SystemToolType: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case playKeypadTouchTone = "play_keypad_touch_tone"
    }
}
