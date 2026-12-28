public import ElevenLabs_Types_1
public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TicketRequesterResponse: Hashable, Sendable, JSON.Coded {
        public var id: String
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
        }
    }
}
