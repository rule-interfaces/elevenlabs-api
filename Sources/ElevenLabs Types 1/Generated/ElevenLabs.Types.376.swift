import Coder_Macros
public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetWorkspacePlanParams: Hashable, Sendable, JSON.Coded {
        @Absent(ElevenLabs.GetWorkspacePlanParams.SmbToolType.getWorkspacePlan)
        public let smbToolType: ElevenLabs.GetWorkspacePlanParams.SmbToolType

        public init() {
            self.smbToolType = .getWorkspacePlan
        }

        private init(smbToolType: ElevenLabs.GetWorkspacePlanParams.SmbToolType) {
            self.smbToolType = smbToolType
        }
    }
}

extension ElevenLabs.GetWorkspacePlanParams.SmbToolType {
    public var description: String { rawValue }
}

extension ElevenLabs.GetWorkspacePlanParams {
    public enum SmbToolType: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case getWorkspacePlan = "get_workspace_plan"
    }
}
