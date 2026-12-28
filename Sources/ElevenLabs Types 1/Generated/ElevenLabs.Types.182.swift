public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Contributor: Hashable, Sendable, JSON.Coded {
        public var name: String
        public var role: String
        public var bio: String?
        public var profileId: String?

        public init(name: String, role: String, bio: String? = nil, profileId: String? = nil) {
            self.name = name
            self.role = role
            self.bio = bio
            self.profileId = profileId
        }
    }
}
