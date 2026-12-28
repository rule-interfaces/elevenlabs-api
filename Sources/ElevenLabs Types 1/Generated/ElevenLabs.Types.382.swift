import Coder_Macros
public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DeleteClientInteractionParams: Hashable, Sendable, JSON.Coded {
        @Absent(ElevenLabs.DeleteClientInteractionParams.SmbToolType.deleteClientInteraction)
        public let smbToolType: ElevenLabs.DeleteClientInteractionParams.SmbToolType

        public init() {
            self.smbToolType = .deleteClientInteraction
        }

        private init(smbToolType: ElevenLabs.DeleteClientInteractionParams.SmbToolType) {
            self.smbToolType = smbToolType
        }
    }
}

extension ElevenLabs.DeleteClientInteractionParams.SmbToolType {
    public var description: String { rawValue }
}

extension ElevenLabs.DeleteClientInteractionParams {
    public enum SmbToolType: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case deleteClientInteraction = "delete_client_interaction"
    }
}
