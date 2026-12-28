public import ElevenLabs_Types_1
public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ListCrawlJobsResponseModel: Hashable, Sendable, JSON.Coded {
        public var crawlJobs: [ElevenLabs.GetCrawlJobResponseModel]
        public var nextCursor: String?

        public init(crawlJobs: [ElevenLabs.GetCrawlJobResponseModel], nextCursor: String? = nil) {
            self.crawlJobs = crawlJobs
            self.nextCursor = nextCursor
        }
    }
}
