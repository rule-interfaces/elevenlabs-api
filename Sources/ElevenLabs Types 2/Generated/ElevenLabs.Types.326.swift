import Coder_Macros
public import ElevenLabs_Types_1
public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SubmitBusinessInfoParams: Hashable, Sendable, JSON.Coded {
        @Absent(ElevenLabs.SubmitBusinessInfoParams.SmbToolType.submitBusinessInfo)
        public let smbToolType: ElevenLabs.SubmitBusinessInfoParams.SmbToolType

        public init() {
            self.smbToolType = .submitBusinessInfo
        }

        private init(smbToolType: ElevenLabs.SubmitBusinessInfoParams.SmbToolType) {
            self.smbToolType = smbToolType
        }
    }
}

extension ElevenLabs.SubmitBusinessInfoParams.SmbToolType {
    public var description: String { rawValue }
}

extension ElevenLabs.SubmitBusinessInfoParams {
    public enum SmbToolType: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case submitBusinessInfo = "submit_business_info"
    }
}
