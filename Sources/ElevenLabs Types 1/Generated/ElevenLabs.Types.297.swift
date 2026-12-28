public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DynamicVariablesConfigOutput: Hashable, Sendable, JSON.Coded {
        public var dynamicVariablePlaceholders: JSON?

        public init(dynamicVariablePlaceholders: JSON? = nil) {
            self.dynamicVariablePlaceholders = dynamicVariablePlaceholders
        }
    }
}
