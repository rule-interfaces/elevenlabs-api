public import ElevenLabs_Types_1
public import ElevenLabs_Types_4
public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ToolResponseMockConfigOutput: Hashable, Sendable, JSON.Coded {
        public var mockResult: String
        public var parameterConditions: [ElevenLabs.UnitTestToolCallParameter]?
        public var isError: Bool?

        public init(mockResult: String, parameterConditions: [ElevenLabs.UnitTestToolCallParameter]? = nil, isError: Bool? = nil) {
            self.mockResult = mockResult
            self.parameterConditions = parameterConditions
            self.isError = isError
        }
    }
}
