import Coder_Macros
public import ElevenLabs_Types_1
public import ElevenLabs_Types_5
public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UpdateStateToolConfigInput: Hashable, Sendable, JSON.Coded {
        @Absent(ElevenLabs.UpdateStateToolConfigInput.SystemToolType.updateState)
        public let systemToolType: ElevenLabs.UpdateStateToolConfigInput.SystemToolType
        public var updates: [ElevenLabs.StateUpdateInput]

        public init(updates: [ElevenLabs.StateUpdateInput]) {
            self.updates = updates
            self.systemToolType = .updateState
        }

        private init(systemToolType: ElevenLabs.UpdateStateToolConfigInput.SystemToolType, updates: [ElevenLabs.StateUpdateInput]) {
            self.systemToolType = systemToolType
            self.updates = updates
        }
    }
}

extension ElevenLabs.UpdateStateToolConfigInput.SystemToolType {
    public var description: String { rawValue }
}

extension ElevenLabs.UpdateStateToolConfigInput {
    public enum SystemToolType: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case updateState = "update_state"
    }
}
