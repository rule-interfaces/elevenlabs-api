import Coder_Macros
public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ListCustomerFacingAgentsParams: Hashable, Sendable, JSON.Coded {
        @Absent(ElevenLabs.ListCustomerFacingAgentsParams.SmbToolType.listCustomerFacingAgents)
        public let smbToolType: ElevenLabs.ListCustomerFacingAgentsParams.SmbToolType

        public init() {
            self.smbToolType = .listCustomerFacingAgents
        }

        private init(smbToolType: ElevenLabs.ListCustomerFacingAgentsParams.SmbToolType) {
            self.smbToolType = smbToolType
        }
    }
}

extension ElevenLabs.ListCustomerFacingAgentsParams.SmbToolType {
    public var description: String { rawValue }
}

extension ElevenLabs.ListCustomerFacingAgentsParams {
    public enum SmbToolType: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case listCustomerFacingAgents = "list_customer_facing_agents"
    }
}
