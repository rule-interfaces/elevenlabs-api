public import ElevenLabs_Types_1
public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TicketEventRequesterAuthorResponse: Hashable, Sendable, JSON.Coded {
        public let type: ElevenLabs.TicketEventRequesterAuthorResponse.TypeValue
        public var id: String?
        public var firstName: String?
        public var lastName: String?
        public var fullName: String?
        public var email: String?

        public init(id: String? = nil, firstName: String? = nil, lastName: String? = nil, fullName: String? = nil, email: String? = nil) {
            self.id = id
            self.firstName = firstName
            self.lastName = lastName
            self.fullName = fullName
            self.email = email
            self.type = .requester
        }

        private init(type: ElevenLabs.TicketEventRequesterAuthorResponse.TypeValue, id: String?, firstName: String?, lastName: String?, fullName: String?, email: String?) {
            self.type = type
            self.id = id
            self.firstName = firstName
            self.lastName = lastName
            self.fullName = fullName
            self.email = email
        }
    }
}

extension ElevenLabs.TicketEventRequesterAuthorResponse.TypeValue {
    public var description: String { rawValue }
}

extension ElevenLabs.TicketEventRequesterAuthorResponse {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case requester
    }
}
