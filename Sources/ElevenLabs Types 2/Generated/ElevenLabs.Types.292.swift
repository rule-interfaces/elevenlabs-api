public import ElevenLabs_Types_1
public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TestConditionRationaleCommonModel: Hashable, Sendable, JSON.Coded {
        public var messages: [String]?
        public var summary: String?

        public init(messages: [String]? = nil, summary: String? = nil) {
            self.messages = messages
            self.summary = summary
        }
    }
}
