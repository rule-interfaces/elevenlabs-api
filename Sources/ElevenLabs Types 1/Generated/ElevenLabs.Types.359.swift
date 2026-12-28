import Coder_Macros
public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ListTransferRulesParams: Hashable, Sendable, JSON.Coded {
        @Absent(ElevenLabs.ListTransferRulesParams.SmbToolType.listTransferRules)
        public let smbToolType: ElevenLabs.ListTransferRulesParams.SmbToolType

        public init() {
            self.smbToolType = .listTransferRules
        }

        private init(smbToolType: ElevenLabs.ListTransferRulesParams.SmbToolType) {
            self.smbToolType = smbToolType
        }
    }
}

extension ElevenLabs.ListTransferRulesParams.SmbToolType {
    public var description: String { rawValue }
}

extension ElevenLabs.ListTransferRulesParams {
    public enum SmbToolType: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case listTransferRules = "list_transfer_rules"
    }
}
