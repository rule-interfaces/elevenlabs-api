import Coder_Macros
public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OwnerListServicesParams: Hashable, Sendable, JSON.Coded {
        @Absent(ElevenLabs.OwnerListServicesParams.SmbToolType.ownerListServices)
        public let smbToolType: ElevenLabs.OwnerListServicesParams.SmbToolType
        public var listKwargs: JSON?

        public init(listKwargs: JSON? = nil) {
            self.listKwargs = listKwargs
            self.smbToolType = .ownerListServices
        }

        private init(smbToolType: ElevenLabs.OwnerListServicesParams.SmbToolType, listKwargs: JSON?) {
            self.smbToolType = smbToolType
            self.listKwargs = listKwargs
        }
    }
}

extension ElevenLabs.OwnerListServicesParams.SmbToolType {
    public var description: String { rawValue }
}

extension ElevenLabs.OwnerListServicesParams {
    public enum SmbToolType: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case ownerListServices = "owner_list_services"
    }
}
