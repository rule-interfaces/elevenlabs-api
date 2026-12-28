import Coder_Macros
public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ListServicesParams: Hashable, Sendable, JSON.Coded {
        @Absent(ElevenLabs.ListServicesParams.SmbToolType.listServices)
        public let smbToolType: ElevenLabs.ListServicesParams.SmbToolType
        public var listKwargs: JSON?

        public init(listKwargs: JSON? = nil) {
            self.listKwargs = listKwargs
            self.smbToolType = .listServices
        }

        private init(smbToolType: ElevenLabs.ListServicesParams.SmbToolType, listKwargs: JSON?) {
            self.smbToolType = smbToolType
            self.listKwargs = listKwargs
        }
    }
}

extension ElevenLabs.ListServicesParams.SmbToolType {
    public var description: String { rawValue }
}

extension ElevenLabs.ListServicesParams {
    public enum SmbToolType: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case listServices = "list_services"
    }
}
