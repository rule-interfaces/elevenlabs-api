import Coder_Macros
public import ElevenLabs_Types_1
public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TransferToAgentToolConfigOutput: Hashable, Sendable, JSON.Coded {
        @Absent(ElevenLabs.TransferToAgentToolConfigOutput.SystemToolType.transferToAgent)
        public let systemToolType: ElevenLabs.TransferToAgentToolConfigOutput.SystemToolType
        public var transfers: [ElevenLabs.AgentTransferOutput]

        public init(transfers: [ElevenLabs.AgentTransferOutput]) {
            self.transfers = transfers
            self.systemToolType = .transferToAgent
        }

        private init(systemToolType: ElevenLabs.TransferToAgentToolConfigOutput.SystemToolType, transfers: [ElevenLabs.AgentTransferOutput]) {
            self.systemToolType = systemToolType
            self.transfers = transfers
        }
    }
}

extension ElevenLabs.TransferToAgentToolConfigOutput.SystemToolType {
    public var description: String { rawValue }
}

extension ElevenLabs.TransferToAgentToolConfigOutput {
    public enum SystemToolType: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case transferToAgent = "transfer_to_agent"
    }
}
