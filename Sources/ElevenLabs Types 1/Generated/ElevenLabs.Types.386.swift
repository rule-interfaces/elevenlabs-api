import Coder_Macros
public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LeaveMessageParams: Hashable, Sendable, JSON.Coded {
        @Absent(ElevenLabs.LeaveMessageParams.SmbToolType.leaveMessage)
        public let smbToolType: ElevenLabs.LeaveMessageParams.SmbToolType

        public init() {
            self.smbToolType = .leaveMessage
        }

        private init(smbToolType: ElevenLabs.LeaveMessageParams.SmbToolType) {
            self.smbToolType = smbToolType
        }
    }
}

extension ElevenLabs.LeaveMessageParams.SmbToolType {
    public var description: String { rawValue }
}

extension ElevenLabs.LeaveMessageParams {
    public enum SmbToolType: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case leaveMessage = "leave_message"
    }
}
