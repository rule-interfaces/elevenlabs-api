import Coder_Macros
public import ElevenLabs_Types_1
public import ElevenLabs_Types_4
public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct WorkspaceServiceAccountResponseModel: Hashable, Sendable, JSON.Coded {
        public var serviceAccountUserId: String
        public var name: String
        @Named("api-keys")
        public var apiKeys: [ElevenLabs.WorkspaceApiKeyResponseModel]
        public var createdAtUnix: Int64?
        public var defaultSharingGroups: [ElevenLabs.DefaultSharingGroupResponseModel]?

        public init(
            serviceAccountUserId: String,
            name: String,
            apiKeys: [ElevenLabs.WorkspaceApiKeyResponseModel],
            createdAtUnix: Int64? = nil,
            defaultSharingGroups: [ElevenLabs.DefaultSharingGroupResponseModel]? = nil
        ) {
            self.serviceAccountUserId = serviceAccountUserId
            self.name = name
            self.apiKeys = apiKeys
            self.createdAtUnix = createdAtUnix
            self.defaultSharingGroups = defaultSharingGroups
        }
    }
}
