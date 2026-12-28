import Coder_Macros
public import ElevenLabs_Types_1
public import ElevenLabs_Types_3
public import ElevenLabs_Types_5
public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TransferToNumberToolConfigOutput: Hashable, Sendable, JSON.Coded {
        @Absent(ElevenLabs.TransferToNumberToolConfigOutput.SystemToolType.transferToNumber)
        public let systemToolType: ElevenLabs.TransferToNumberToolConfigOutput.SystemToolType
        public var transfers: [ElevenLabs.PhoneNumberTransfer]
        public var transferRules: [ElevenLabs.TransferRuleOutput]?
        public var enableClientMessage: Bool?

        public init(transfers: [ElevenLabs.PhoneNumberTransfer], transferRules: [ElevenLabs.TransferRuleOutput]? = nil, enableClientMessage: Bool? = nil) {
            self.transfers = transfers
            self.transferRules = transferRules
            self.enableClientMessage = enableClientMessage
            self.systemToolType = .transferToNumber
        }

        private init(
            systemToolType: ElevenLabs.TransferToNumberToolConfigOutput.SystemToolType,
            transfers: [ElevenLabs.PhoneNumberTransfer],
            transferRules: [ElevenLabs.TransferRuleOutput]?,
            enableClientMessage: Bool?
        ) {
            self.systemToolType = systemToolType
            self.transfers = transfers
            self.transferRules = transferRules
            self.enableClientMessage = enableClientMessage
        }
    }
}

extension ElevenLabs.TransferToNumberToolConfigOutput.SystemToolType {
    public var description: String { rawValue }
}

extension ElevenLabs.TransferToNumberToolConfigOutput {
    public enum SystemToolType: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case transferToNumber = "transfer_to_number"
    }
}
