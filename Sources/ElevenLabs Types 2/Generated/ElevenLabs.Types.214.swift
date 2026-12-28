public import ElevenLabs_Types_1
public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SafetyResponseModel: Hashable, Sendable, JSON.Coded {
        public var isBlockedIvc: Bool?
        public var isBlockedNonIvc: Bool?
        public var ignoreSafetyEvaluation: Bool?

        public init(isBlockedIvc: Bool? = nil, isBlockedNonIvc: Bool? = nil, ignoreSafetyEvaluation: Bool? = nil) {
            self.isBlockedIvc = isBlockedIvc
            self.isBlockedNonIvc = isBlockedNonIvc
            self.ignoreSafetyEvaluation = ignoreSafetyEvaluation
        }
    }
}
