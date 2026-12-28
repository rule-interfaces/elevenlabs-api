public import ElevenLabs_Types_1
public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RequiredConstraint: Hashable, Sendable, JSON.Coded {
        public var required: [String]

        public init(required: [String]) {
            self.required = required
        }
    }
}
