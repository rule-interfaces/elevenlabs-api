public import ElevenLabs_Types_1
public import ElevenLabs_Types_5
public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MCPServersResponseModel: Hashable, Sendable, JSON.Coded {
        public var mcpServers: [ElevenLabs.MCPServerResponseModel]

        public init(mcpServers: [ElevenLabs.MCPServerResponseModel]) {
            self.mcpServers = mcpServers
        }
    }
}

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct WorkspaceConfigResponse: Hashable, Sendable, JSON.Coded {
        public var version: Int64
        public var config: ElevenLabs.CampaignConfigOutput

        public init(version: Int64, config: ElevenLabs.CampaignConfigOutput) {
            self.version = version
            self.config = config
        }
    }
}
