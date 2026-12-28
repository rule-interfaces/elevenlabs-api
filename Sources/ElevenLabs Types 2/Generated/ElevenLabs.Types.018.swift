import Coder_Macros
public import ElevenLabs_Types_1
public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PronunciationDictionaryRulesResponseModel: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var versionId: String
        public var versionRulesNum: Int64

        public init(id: String, versionId: String, versionRulesNum: Int64) {
            self.id = id
            self.versionId = versionId
            self.versionRulesNum = versionRulesNum
        }
    }
}

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct WorkspaceCreateApiKeyResponseModel: Hashable, Sendable, JSON.Coded {
        @Named("xi-api-key")
        public var xiApiKey: String
        public var keyId: String

        public init(xiApiKey: String, keyId: String) {
            self.xiApiKey = xiApiKey
            self.keyId = keyId
        }
    }
}
