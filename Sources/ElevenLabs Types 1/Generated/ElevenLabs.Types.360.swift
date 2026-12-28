import Coder_Macros
public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CreateTransferRuleParams: Hashable, Sendable, JSON.Coded {
        @Absent(ElevenLabs.CreateTransferRuleParams.SmbToolType.createTransferRule)
        public let smbToolType: ElevenLabs.CreateTransferRuleParams.SmbToolType
        public var postDialDigitsEnabled: Bool?

        public init(postDialDigitsEnabled: Bool? = nil) {
            self.postDialDigitsEnabled = postDialDigitsEnabled
            self.smbToolType = .createTransferRule
        }

        private init(smbToolType: ElevenLabs.CreateTransferRuleParams.SmbToolType, postDialDigitsEnabled: Bool?) {
            self.smbToolType = smbToolType
            self.postDialDigitsEnabled = postDialDigitsEnabled
        }
    }
}

extension ElevenLabs.CreateTransferRuleParams.SmbToolType {
    public var description: String { rawValue }
}

extension ElevenLabs.CreateTransferRuleParams {
    public enum SmbToolType: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case createTransferRule = "create_transfer_rule"
    }
}
