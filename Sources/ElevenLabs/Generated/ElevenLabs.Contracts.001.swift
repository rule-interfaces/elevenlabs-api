public import ElevenLabs_Calls_1
import ElevenLabs_Contracts_2
import ElevenLabs_Contracts_6
public import ElevenLabs_Types
public import ElevenLabs_Types_1
public import JSON

extension ElevenLabs.Path.V1.Convai.KnowledgeBase {
    public struct CrawlJob: Sendable {
        package let contract: ElevenLabsContracts.API
        package let crawlJobId: String
    }
}

extension ElevenLabs.Path.V1.Convai.KnowledgeBase {
    public func crawlJob(_ crawlJobId: String) -> ElevenLabs.Path.V1.Convai.KnowledgeBase.CrawlJob { .init(contract: contract, crawlJobId: crawlJobId) }
}

extension ElevenLabs.Path.V1.Convai.KnowledgeBase.CrawlJob {
    public func get() async throws(ElevenLabs.Failure) -> ElevenLabs.GetCrawlJobResponseModel { try await self.contract.v1.convai.knowledgeBase.crawl.get(crawlJobId: self.crawlJobId) }

    public func cancel() async throws(ElevenLabs.Failure) -> JSON { try await self.contract.v1.convai.knowledgeBase.crawl.cancel(crawlJobId: self.crawlJobId) }
}
