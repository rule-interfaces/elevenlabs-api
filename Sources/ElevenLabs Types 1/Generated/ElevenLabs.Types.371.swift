import Coder_Macros
public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MarkActivityReadParams: Hashable, Sendable, JSON.Coded {
        @Absent(ElevenLabs.MarkActivityReadParams.SmbToolType.markActivityRead)
        public let smbToolType: ElevenLabs.MarkActivityReadParams.SmbToolType

        public init() {
            self.smbToolType = .markActivityRead
        }

        private init(smbToolType: ElevenLabs.MarkActivityReadParams.SmbToolType) {
            self.smbToolType = smbToolType
        }
    }
}

extension ElevenLabs.MarkActivityReadParams.SmbToolType {
    public var description: String { rawValue }
}

extension ElevenLabs.MarkActivityReadParams {
    public enum SmbToolType: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case markActivityRead = "mark_activity_read"
    }
}
