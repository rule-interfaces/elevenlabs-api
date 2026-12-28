import ElevenLabs_Contracts_2
import ElevenLabs_Contracts_6
public import ElevenLabs_Types
public import ElevenLabs_Types_3

extension ElevenLabs.Path.V1.Convai.KnowledgeBase {
    public struct Crawl: Sendable {
        package let contract: ElevenLabsContracts.API
    }
}

extension ElevenLabs.Path.V1.Convai.KnowledgeBase {
    public var crawl: ElevenLabs.Path.V1.Convai.KnowledgeBase.Crawl { .init(contract: contract) }
}

extension ElevenLabs.Path.V1.Convai.KnowledgeBase.Crawl {
    public func list(includeJobIds: [String]? = nil, pageSize: Int64? = nil, cursor: String? = nil) async throws(ElevenLabs.Failure) -> ElevenLabs.ListCrawlJobsResponseModel {
        try await self.contract.v1.convai.knowledgeBase.crawl.list(
            ElevenLabsContracts2.V1.Convai.KnowledgeBase.Crawl.Request.ListQuery(includeJobIds: includeJobIds, pageSize: pageSize, cursor: cursor)
        )
    }

    public func create(
        url: String,
        maxDepth: Int64? = nil,
        maxPages: Int64? = nil,
        pattern: String? = nil,
        excludePatterns: [String]? = nil,
        sitemapUrls: [String]? = nil,
        parentFolderId: String? = nil,
        enableAutoSync: Bool? = nil,
        autoRemove: Bool? = nil,
        autoDiscover: Bool? = nil,
        minimumFrequencyDays: Int64? = nil
    ) async throws(ElevenLabs.Failure) -> ElevenLabs.CreateCrawlJobResponseModel {
        try await self.contract.v1.convai.knowledgeBase.crawl.create(
            ElevenLabsContracts2.V1.Convai.KnowledgeBase.Crawl.Request.Create(
                url: url,
                maxDepth: maxDepth,
                maxPages: maxPages,
                pattern: pattern,
                excludePatterns: excludePatterns,
                sitemapUrls: sitemapUrls,
                parentFolderId: parentFolderId,
                enableAutoSync: enableAutoSync,
                autoRemove: autoRemove,
                autoDiscover: autoDiscover,
                minimumFrequencyDays: minimumFrequencyDays
            )
        )
    }
}
