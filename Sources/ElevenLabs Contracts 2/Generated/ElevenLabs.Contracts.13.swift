public import ElevenLabs_Types
public import ElevenLabs_Types_1
public import ElevenLabs_Types_3
public import Form
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension ElevenLabsContracts2.V1.Convai.KnowledgeBase {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Crawl: Crawl.Interface, Sendable {
        public protocol Interface {
            func list(_ query: ElevenLabsContracts2.V1.Convai.KnowledgeBase.Crawl.Request.ListQuery) async throws(ElevenLabs.Failure) -> ElevenLabs.ListCrawlJobsResponseModel
            func create(_ request: ElevenLabsContracts2.V1.Convai.KnowledgeBase.Crawl.Request.Create) async throws(ElevenLabs.Failure) -> ElevenLabs.CreateCrawlJobResponseModel
            func get(crawlJobId: String) async throws(ElevenLabs.Failure) -> ElevenLabs.GetCrawlJobResponseModel
            func cancel(crawlJobId: String) async throws(ElevenLabs.Failure) -> JSON
        }
    }
}

extension ElevenLabsContracts2.V1.Convai.KnowledgeBase.Crawl: HTTP.Interface {}

extension ElevenLabsContracts2.V1.Convai.KnowledgeBase.Crawl.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/convai/knowledge-base/crawl"
        HTTP.Query.form(ElevenLabsContracts2.V1.Convai.KnowledgeBase.Crawl.Request.ListQuery.self)
    }
}

extension ElevenLabsContracts2.V1.Convai.KnowledgeBase.Crawl.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/convai/knowledge-base/crawl"
        HTTP.Body.json(ElevenLabsContracts2.V1.Convai.KnowledgeBase.Crawl.Request.Create.self)
    }
}

extension ElevenLabsContracts2.V1.Convai.KnowledgeBase.Crawl.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/convai/knowledge-base/crawl"
        \.crawlJobId
    }
}

extension ElevenLabsContracts2.V1.Convai.KnowledgeBase.Crawl.Cancel: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/convai/knowledge-base/crawl"
        \.crawlJobId
        "cancel"
    }
}

extension ElevenLabsContracts2.V1.Convai.KnowledgeBase.Crawl {
    public enum Request {}
}

extension ElevenLabsContracts2.V1.Convai.KnowledgeBase.Crawl.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var includeJobIds: [String]?
        public var pageSize: Int64?
        public var cursor: String?

        public init(includeJobIds: [String]? = nil, pageSize: Int64? = nil, cursor: String? = nil) {
            self.includeJobIds = includeJobIds
            self.pageSize = pageSize
            self.cursor = cursor
        }
    }
}

extension ElevenLabsContracts2.V1.Convai.KnowledgeBase.Crawl.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var url: String
        public var maxDepth: Int64?
        public var maxPages: Int64?
        public var pattern: String?
        public var excludePatterns: [String]?
        public var sitemapUrls: [String]?
        public var parentFolderId: String?
        public var enableAutoSync: Bool?
        public var autoRemove: Bool?
        public var autoDiscover: Bool?
        public var minimumFrequencyDays: Int64?

        public init(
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
        ) {
            self.url = url
            self.maxDepth = maxDepth
            self.maxPages = maxPages
            self.pattern = pattern
            self.excludePatterns = excludePatterns
            self.sitemapUrls = sitemapUrls
            self.parentFolderId = parentFolderId
            self.enableAutoSync = enableAutoSync
            self.autoRemove = autoRemove
            self.autoDiscover = autoDiscover
            self.minimumFrequencyDays = minimumFrequencyDays
        }
    }
}
