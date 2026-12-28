import Coder_Macros
public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EndCallToolConfig: Hashable, Sendable, JSON.Coded {
        @Absent(ElevenLabs.EndCallToolConfig.SystemToolType.endCall)
        public let systemToolType: ElevenLabs.EndCallToolConfig.SystemToolType

        public init() {
            self.systemToolType = .endCall
        }

        private init(systemToolType: ElevenLabs.EndCallToolConfig.SystemToolType) {
            self.systemToolType = systemToolType
        }
    }
}

extension ElevenLabs.EndCallToolConfig.SystemToolType {
    public var description: String { rawValue }
}

extension ElevenLabs.EndCallToolConfig {
    public enum SystemToolType: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case endCall = "end_call"
    }
}
