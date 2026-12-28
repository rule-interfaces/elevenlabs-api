import Coder_Macros
public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ListNewActivityParams: Hashable, Sendable, JSON.Coded {
        @Absent(ElevenLabs.ListNewActivityParams.SmbToolType.listNewActivity)
        public let smbToolType: ElevenLabs.ListNewActivityParams.SmbToolType

        public init() {
            self.smbToolType = .listNewActivity
        }

        private init(smbToolType: ElevenLabs.ListNewActivityParams.SmbToolType) {
            self.smbToolType = smbToolType
        }
    }
}

extension ElevenLabs.ListNewActivityParams.SmbToolType {
    public var description: String { rawValue }
}

extension ElevenLabs.ListNewActivityParams {
    public enum SmbToolType: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case listNewActivity = "list_new_activity"
    }
}
