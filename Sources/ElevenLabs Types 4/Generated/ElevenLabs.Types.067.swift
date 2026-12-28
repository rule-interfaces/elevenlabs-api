import Coder_Macros
public import ElevenLabs_Types_1
public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TransferToAgentToolConfigInput: Hashable, Sendable, JSON.Coded {
        @Absent(ElevenLabs.TransferToAgentToolConfigInput.SystemToolType.transferToAgent)
        public let systemToolType: ElevenLabs.TransferToAgentToolConfigInput.SystemToolType
        public var transfers: [ElevenLabs.AgentTransferInput]

        public init(transfers: [ElevenLabs.AgentTransferInput]) {
            self.transfers = transfers
            self.systemToolType = .transferToAgent
        }

        private init(systemToolType: ElevenLabs.TransferToAgentToolConfigInput.SystemToolType, transfers: [ElevenLabs.AgentTransferInput]) {
            self.systemToolType = systemToolType
            self.transfers = transfers
        }
    }
}

extension ElevenLabs.TransferToAgentToolConfigInput.SystemToolType {
    public var description: String { rawValue }
}

extension ElevenLabs.TransferToAgentToolConfigInput {
    public enum SystemToolType: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case transferToAgent = "transfer_to_agent"
    }
}
