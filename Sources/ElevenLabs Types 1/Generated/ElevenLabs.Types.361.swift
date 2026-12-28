import Coder_Macros
public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DeleteTransferRuleParams: Hashable, Sendable, JSON.Coded {
        @Absent(ElevenLabs.DeleteTransferRuleParams.SmbToolType.deleteTransferRule)
        public let smbToolType: ElevenLabs.DeleteTransferRuleParams.SmbToolType

        public init() {
            self.smbToolType = .deleteTransferRule
        }

        private init(smbToolType: ElevenLabs.DeleteTransferRuleParams.SmbToolType) {
            self.smbToolType = smbToolType
        }
    }
}

extension ElevenLabs.DeleteTransferRuleParams.SmbToolType {
    public var description: String { rawValue }
}

extension ElevenLabs.DeleteTransferRuleParams {
    public enum SmbToolType: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case deleteTransferRule = "delete_transfer_rule"
    }
}
