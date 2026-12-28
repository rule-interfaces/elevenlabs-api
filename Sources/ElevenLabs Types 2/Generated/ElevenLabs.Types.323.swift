import Coder_Macros
public import ElevenLabs_Types_1
public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UpdateTransferRuleParams: Hashable, Sendable, JSON.Coded {
        @Absent(ElevenLabs.UpdateTransferRuleParams.SmbToolType.updateTransferRule)
        public let smbToolType: ElevenLabs.UpdateTransferRuleParams.SmbToolType
        public var postDialDigitsEnabled: Bool?

        public init(postDialDigitsEnabled: Bool? = nil) {
            self.postDialDigitsEnabled = postDialDigitsEnabled
            self.smbToolType = .updateTransferRule
        }

        private init(smbToolType: ElevenLabs.UpdateTransferRuleParams.SmbToolType, postDialDigitsEnabled: Bool?) {
            self.smbToolType = smbToolType
            self.postDialDigitsEnabled = postDialDigitsEnabled
        }
    }
}

extension ElevenLabs.UpdateTransferRuleParams.SmbToolType {
    public var description: String { rawValue }
}

extension ElevenLabs.UpdateTransferRuleParams {
    public enum SmbToolType: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case updateTransferRule = "update_transfer_rule"
    }
}
