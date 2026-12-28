public import ElevenLabs_Types_1
public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AgentTestingSettings: Hashable, Sendable, JSON.Coded {
        public var attachedTests: [ElevenLabs.AttachedTestModel]?

        public init(attachedTests: [ElevenLabs.AttachedTestModel]? = nil) {
            self.attachedTests = attachedTests
        }
    }
}

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AuthSettings: Hashable, Sendable, JSON.Coded {
        public var enableAuth: Bool?
        public var allowlist: [ElevenLabs.AllowlistItem]?
        public var requireOriginHeader: Bool?
        public var shareableToken: String?

        public init(enableAuth: Bool? = nil, allowlist: [ElevenLabs.AllowlistItem]? = nil, requireOriginHeader: Bool? = nil, shareableToken: String? = nil) {
            self.enableAuth = enableAuth
            self.allowlist = allowlist
            self.requireOriginHeader = requireOriginHeader
            self.shareableToken = shareableToken
        }
    }
}
