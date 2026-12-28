public import ElevenLabs_Types_1
public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct WorkspaceGroupByNameResponseModel: Hashable, Sendable, JSON.Coded {
        public var name: String
        public var id: String
        public var membersEmails: [String]

        public init(name: String, id: String, membersEmails: [String]) {
            self.name = name
            self.id = id
            self.membersEmails = membersEmails
        }
    }
}

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UpdateWorkspaceGroupUsageLimitResponseModel: Hashable, Sendable, JSON.Coded {
        public var status: String

        public init(status: String) {
            self.status = status
        }
    }
}

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UpdateMemberUsageLimitResponseModel: Hashable, Sendable, JSON.Coded {
        public var status: String

        public init(status: String) {
            self.status = status
        }
    }
}
