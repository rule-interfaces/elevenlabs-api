public import ElevenLabs_Types_1
public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TicketEventThirdPartyAuthorResponse: Hashable, Sendable, JSON.Coded {
        public var id: String
        public let type: ElevenLabs.TicketEventThirdPartyAuthorResponse.TypeValue
        public var firstName: String?
        public var lastName: String?
        public var fullName: String?
        public var email: String?

        public init(id: String, firstName: String? = nil, lastName: String? = nil, fullName: String? = nil, email: String? = nil) {
            self.id = id
            self.firstName = firstName
            self.lastName = lastName
            self.fullName = fullName
            self.email = email
            self.type = .thirdParty
        }

        private init(id: String, type: ElevenLabs.TicketEventThirdPartyAuthorResponse.TypeValue, firstName: String?, lastName: String?, fullName: String?, email: String?) {
            self.id = id
            self.type = type
            self.firstName = firstName
            self.lastName = lastName
            self.fullName = fullName
            self.email = email
        }
    }
}

extension ElevenLabs.TicketEventThirdPartyAuthorResponse.TypeValue {
    public var description: String { rawValue }
}

extension ElevenLabs.TicketEventThirdPartyAuthorResponse {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case thirdParty = "third_party"
    }
}
