public import ElevenLabs_Types_1
public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UserModel: Hashable, Sendable, JSON.Coded {
        public var name: String?
        public var uid: String?
        public var typeId: Int64?
        public var type: String?
        public var emailAddr: String?
        public var fullName: String?
        public var domain: String?

        public init(name: String? = nil, uid: String? = nil, typeId: Int64? = nil, type: String? = nil, emailAddr: String? = nil, fullName: String? = nil, domain: String? = nil) {
            self.name = name
            self.uid = uid
            self.typeId = typeId
            self.type = type
            self.emailAddr = emailAddr
            self.fullName = fullName
            self.domain = domain
        }
    }
}
