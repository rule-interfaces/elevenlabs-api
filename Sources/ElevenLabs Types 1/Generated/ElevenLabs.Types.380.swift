import Coder_Macros
public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ListClientInteractionsParams: Hashable, Sendable, JSON.Coded {
        @Absent(ElevenLabs.ListClientInteractionsParams.SmbToolType.listClientInteractions)
        public let smbToolType: ElevenLabs.ListClientInteractionsParams.SmbToolType

        public init() {
            self.smbToolType = .listClientInteractions
        }

        private init(smbToolType: ElevenLabs.ListClientInteractionsParams.SmbToolType) {
            self.smbToolType = smbToolType
        }
    }
}

extension ElevenLabs.ListClientInteractionsParams.SmbToolType {
    public var description: String { rawValue }
}

extension ElevenLabs.ListClientInteractionsParams {
    public enum SmbToolType: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case listClientInteractions = "list_client_interactions"
    }
}
