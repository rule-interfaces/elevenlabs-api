public import ElevenLabs_Types_1
public import ElevenLabs_Types_2
public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EnvironmentsListResponse: Hashable, Sendable, JSON.Coded {
        public var environments: [ElevenLabs.EnvironmentResponse]

        public init(environments: [ElevenLabs.EnvironmentResponse]) {
            self.environments = environments
        }
    }
}

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ConversationGroupResponseModel: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var title: String
        public var accessInfo: ElevenLabs.ResourceAccessInfo
        public var sharing: ElevenLabs.ConversationGroupSharingSummary
        public var createdAtUnixSecs: Int64
        public var description: String?

        public init(id: String, title: String, accessInfo: ElevenLabs.ResourceAccessInfo, sharing: ElevenLabs.ConversationGroupSharingSummary, createdAtUnixSecs: Int64, description: String? = nil) {
            self.id = id
            self.title = title
            self.accessInfo = accessInfo
            self.sharing = sharing
            self.createdAtUnixSecs = createdAtUnixSecs
            self.description = description
        }
    }
}
