public import ElevenLabs_Types_1
public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetTestsSummariesByIdsResponseModel: Hashable, Sendable, JSON.Coded {
        public var tests: [String: ElevenLabs.UnitTestSummaryResponseModel]

        public init(tests: [String: ElevenLabs.UnitTestSummaryResponseModel]) {
            self.tests = tests
        }
    }
}

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetTestsPageResponseModel: Hashable, Sendable, JSON.Coded {
        public var tests: [ElevenLabs.UnitTestSummaryResponseModel]
        public var hasMore: Bool
        public var nextCursor: String?

        public init(tests: [ElevenLabs.UnitTestSummaryResponseModel], hasMore: Bool, nextCursor: String? = nil) {
            self.tests = tests
            self.hasMore = hasMore
            self.nextCursor = nextCursor
        }
    }
}
