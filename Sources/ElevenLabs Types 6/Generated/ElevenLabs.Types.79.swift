public import ElevenLabs_Types_1
public import ElevenLabs_Types_5
public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UpdateStateToolConfigOutput: Hashable, Sendable, JSON.Coded {
        public let systemToolType: ElevenLabs.UpdateStateToolConfigOutput.SystemToolType
        public var updates: [ElevenLabs.StateUpdateOutput]

        public init(updates: [ElevenLabs.StateUpdateOutput]) {
            self.updates = updates
            self.systemToolType = .updateState
        }

        private init(systemToolType: ElevenLabs.UpdateStateToolConfigOutput.SystemToolType, updates: [ElevenLabs.StateUpdateOutput]) {
            self.systemToolType = systemToolType
            self.updates = updates
        }
    }
}

extension ElevenLabs.UpdateStateToolConfigOutput.SystemToolType {
    public var description: String { rawValue }
}

extension ElevenLabs.UpdateStateToolConfigOutput {
    public enum SystemToolType: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case updateState = "update_state"
    }
}
