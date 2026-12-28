import Coder_Macros
public import ElevenLabs_Types_1
public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TestsFeatureUsageCommonModel: Hashable, Sendable, JSON.Coded {
        public var enabled: Bool?
        public var testsRanAfterLastModification: Bool?
        @Named("tests_ran_in_last_7_days")
        public var testsRanInLast7Days: Bool?

        public init(enabled: Bool? = nil, testsRanAfterLastModification: Bool? = nil, testsRanInLast7Days: Bool? = nil) {
            self.enabled = enabled
            self.testsRanAfterLastModification = testsRanAfterLastModification
            self.testsRanInLast7Days = testsRanInLast7Days
        }
    }
}
