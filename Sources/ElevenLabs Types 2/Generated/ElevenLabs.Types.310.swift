import Coder_Macros
public import ElevenLabs_Types_1
public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SendCustomEmailParams: Hashable, Sendable, JSON.Coded {
        @Absent(ElevenLabs.SendCustomEmailParams.SmbToolType.sendCustomEmail)
        public let smbToolType: ElevenLabs.SendCustomEmailParams.SmbToolType

        public init() {
            self.smbToolType = .sendCustomEmail
        }

        private init(smbToolType: ElevenLabs.SendCustomEmailParams.SmbToolType) {
            self.smbToolType = smbToolType
        }
    }
}

extension ElevenLabs.SendCustomEmailParams.SmbToolType {
    public var description: String { rawValue }
}

extension ElevenLabs.SendCustomEmailParams {
    public enum SmbToolType: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case sendCustomEmail = "send_custom_email"
    }
}
