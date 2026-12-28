public import ElevenLabs_Types_1
public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ReceptionTeamMemberResponse: Hashable, Sendable, JSON.Coded {
        public var userId: String
        public var email: String
        public var isOwner: Bool
        public var isAdmin: Bool
        public var firstName: String?
        public var pictureUrl: String?
        public var isSuspended: Bool?

        public init(userId: String, email: String, isOwner: Bool, isAdmin: Bool, firstName: String? = nil, pictureUrl: String? = nil, isSuspended: Bool? = nil) {
            self.userId = userId
            self.email = email
            self.isOwner = isOwner
            self.isAdmin = isAdmin
            self.firstName = firstName
            self.pictureUrl = pictureUrl
            self.isSuspended = isSuspended
        }
    }
}
