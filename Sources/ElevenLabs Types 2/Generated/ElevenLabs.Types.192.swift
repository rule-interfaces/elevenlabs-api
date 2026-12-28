public import ElevenLabs_Types_1
public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ActorModel: Hashable, Sendable, JSON.Coded {
        public var user: ElevenLabs.UserModel
        public var appName: String?
        public var appUid: String?
        public var session: JSON?

        public init(user: ElevenLabs.UserModel, appName: String? = nil, appUid: String? = nil, session: JSON? = nil) {
            self.user = user
            self.appName = appName
            self.appUid = appUid
            self.session = session
        }
    }
}
