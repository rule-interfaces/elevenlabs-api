import Coder_Macros
public import ElevenLabs_Types_1
public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct WorkspaceApiKeyListResponseModel: Hashable, Sendable, JSON.Coded {
        @Named("api-keys")
        public var apiKeys: [ElevenLabs.WorkspaceApiKeyResponseModel]

        public init(apiKeys: [ElevenLabs.WorkspaceApiKeyResponseModel]) {
            self.apiKeys = apiKeys
        }
    }
}

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct WorkspaceAuditLogsPageResponse: Hashable, Sendable, JSON.Coded {
        public var entries: [ElevenLabs.WorkspaceAuditLogEntryResponse]
        public var hasMore: Bool
        public var nextCursor: String?

        public init(entries: [ElevenLabs.WorkspaceAuditLogEntryResponse], hasMore: Bool, nextCursor: String? = nil) {
            self.entries = entries
            self.hasMore = hasMore
            self.nextCursor = nextCursor
        }
    }
}
