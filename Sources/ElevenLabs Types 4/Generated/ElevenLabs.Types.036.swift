public import ElevenLabs_Types_1
public import ElevenLabs_Types_3
public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EnvironmentVariablesListResponse: Hashable, Sendable, JSON.Coded {
        public var environmentVariables: [ElevenLabs.EnvironmentVariableResponse]
        public var hasMore: Bool
        public var nextCursor: String?

        public init(environmentVariables: [ElevenLabs.EnvironmentVariableResponse], hasMore: Bool, nextCursor: String? = nil) {
            self.environmentVariables = environmentVariables
            self.hasMore = hasMore
            self.nextCursor = nextCursor
        }
    }
}
