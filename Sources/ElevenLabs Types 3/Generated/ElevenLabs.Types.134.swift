public import ElevenLabs_Types_1
public import ElevenLabs_Types_2
public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RequiredConstraints: Hashable, Sendable, JSON.Coded {
        public var anyOf: [ElevenLabs.RequiredConstraint]?
        public var allOf: [ElevenLabs.RequiredConstraint]?

        public init(anyOf: [ElevenLabs.RequiredConstraint]? = nil, allOf: [ElevenLabs.RequiredConstraint]? = nil) {
            self.anyOf = anyOf
            self.allOf = allOf
        }
    }
}
