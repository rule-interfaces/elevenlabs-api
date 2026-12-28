import Coder_Macros
public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetConversationDetailsParams: Hashable, Sendable, JSON.Coded {
        @Absent(ElevenLabs.GetConversationDetailsParams.SmbToolType.getConversationDetails)
        public let smbToolType: ElevenLabs.GetConversationDetailsParams.SmbToolType

        public init() {
            self.smbToolType = .getConversationDetails
        }

        private init(smbToolType: ElevenLabs.GetConversationDetailsParams.SmbToolType) {
            self.smbToolType = smbToolType
        }
    }
}

extension ElevenLabs.GetConversationDetailsParams.SmbToolType {
    public var description: String { rawValue }
}

extension ElevenLabs.GetConversationDetailsParams {
    public enum SmbToolType: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case getConversationDetails = "get_conversation_details"
    }
}
