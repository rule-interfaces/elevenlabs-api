public import ElevenLabs_Types_1
public import ElevenLabs_Types_3
public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DubbingProjectListResponse: Hashable, Sendable, JSON.Coded {
        public var projects: [ElevenLabs.DubbingProjectResponse]
        public var nextCursor: String?

        public init(projects: [ElevenLabs.DubbingProjectResponse], nextCursor: String? = nil) {
            self.projects = projects
            self.nextCursor = nextCursor
        }
    }
}

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DubbingMetadataPageResponseModel: Hashable, Sendable, JSON.Coded {
        public var dubs: [ElevenLabs.DubbingMetadataResponse]
        public var hasMore: Bool
        public var nextCursor: String?

        public init(dubs: [ElevenLabs.DubbingMetadataResponse], hasMore: Bool, nextCursor: String? = nil) {
            self.dubs = dubs
            self.hasMore = hasMore
            self.nextCursor = nextCursor
        }
    }
}
