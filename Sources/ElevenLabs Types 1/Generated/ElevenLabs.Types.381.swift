import Coder_Macros
public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CreateClientInteractionParams: Hashable, Sendable, JSON.Coded {
        @Absent(ElevenLabs.CreateClientInteractionParams.SmbToolType.createClientInteraction)
        public let smbToolType: ElevenLabs.CreateClientInteractionParams.SmbToolType

        public init() {
            self.smbToolType = .createClientInteraction
        }

        private init(smbToolType: ElevenLabs.CreateClientInteractionParams.SmbToolType) {
            self.smbToolType = smbToolType
        }
    }
}

extension ElevenLabs.CreateClientInteractionParams.SmbToolType {
    public var description: String { rawValue }
}

extension ElevenLabs.CreateClientInteractionParams {
    public enum SmbToolType: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case createClientInteraction = "create_client_interaction"
    }
}
