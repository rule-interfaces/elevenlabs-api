import Coder_Macros
public import ElevenLabs_Types_1
public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TicketRequesterBySlackRequest: Hashable, Sendable, JSON.Coded {
        @Absent(ElevenLabs.TicketRequesterBySlackRequest.TypeValue.slack)
        public let type: ElevenLabs.TicketRequesterBySlackRequest.TypeValue
        public var teamId: String
        public var userId: String
        public var fullName: String?

        public init(teamId: String, userId: String, fullName: String? = nil) {
            self.teamId = teamId
            self.userId = userId
            self.fullName = fullName
            self.type = .slack
        }

        private init(type: ElevenLabs.TicketRequesterBySlackRequest.TypeValue, teamId: String, userId: String, fullName: String?) {
            self.type = type
            self.teamId = teamId
            self.userId = userId
            self.fullName = fullName
        }
    }
}

extension ElevenLabs.TicketRequesterBySlackRequest.TypeValue {
    public var description: String { rawValue }
}

extension ElevenLabs.TicketRequesterBySlackRequest {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case slack
    }
}
