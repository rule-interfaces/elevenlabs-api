import Coder_Macros
public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ConfirmChangeParams: Hashable, Sendable, JSON.Coded {
        @Absent(ElevenLabs.ConfirmChangeParams.SmbToolType.smbConfirmChange)
        public let smbToolType: ElevenLabs.ConfirmChangeParams.SmbToolType

        public init() {
            self.smbToolType = .smbConfirmChange
        }

        private init(smbToolType: ElevenLabs.ConfirmChangeParams.SmbToolType) {
            self.smbToolType = smbToolType
        }
    }
}

extension ElevenLabs.ConfirmChangeParams.SmbToolType {
    public var description: String { rawValue }
}

extension ElevenLabs.ConfirmChangeParams {
    public enum SmbToolType: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case smbConfirmChange = "smb_confirm_change"
    }
}
