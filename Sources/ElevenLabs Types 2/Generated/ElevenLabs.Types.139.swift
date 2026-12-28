import Coder_Macros
public import ElevenLabs_Types_1
public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SkipTurnToolConfig: Hashable, Sendable, JSON.Coded {
        @Absent(ElevenLabs.SkipTurnToolConfig.SystemToolType.skipTurn)
        public let systemToolType: ElevenLabs.SkipTurnToolConfig.SystemToolType
        public var waitTimeoutSecs: Double?

        public init(waitTimeoutSecs: Double? = nil) {
            self.waitTimeoutSecs = waitTimeoutSecs
            self.systemToolType = .skipTurn
        }

        private init(systemToolType: ElevenLabs.SkipTurnToolConfig.SystemToolType, waitTimeoutSecs: Double?) {
            self.systemToolType = systemToolType
            self.waitTimeoutSecs = waitTimeoutSecs
        }
    }
}

extension ElevenLabs.SkipTurnToolConfig.SystemToolType {
    public var description: String { rawValue }
}

extension ElevenLabs.SkipTurnToolConfig {
    public enum SystemToolType: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case skipTurn = "skip_turn"
    }
}
