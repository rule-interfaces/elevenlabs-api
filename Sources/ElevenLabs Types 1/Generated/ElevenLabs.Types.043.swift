public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetCrawlJobResponseModel: Hashable, Sendable, JSON.Coded {
        public var seedUrl: String
        public var maxPages: Int64
        public var rootFolderId: String
        public var updatedAt: Int64
        public var id: String
        public var createdAt: Int64
        public var type: ElevenLabs.GetCrawlJobResponseModel.TypeValue?
        public var pattern: String?
        public var excludePatterns: [String]?
        public var autoDiscover: Bool?
        public var status: ElevenLabs.GetCrawlJobResponseModel.Status?
        public var pagesIdentified: Int64?
        public var pagesScraped: Int64?
        public var pagesSkipped: Int64?
        public var pagesFailed: Int64?

        public init(
            seedUrl: String,
            maxPages: Int64,
            rootFolderId: String,
            updatedAt: Int64,
            id: String,
            createdAt: Int64,
            type: ElevenLabs.GetCrawlJobResponseModel.TypeValue? = nil,
            pattern: String? = nil,
            excludePatterns: [String]? = nil,
            autoDiscover: Bool? = nil,
            status: ElevenLabs.GetCrawlJobResponseModel.Status? = nil,
            pagesIdentified: Int64? = nil,
            pagesScraped: Int64? = nil,
            pagesSkipped: Int64? = nil,
            pagesFailed: Int64? = nil
        ) {
            self.seedUrl = seedUrl
            self.maxPages = maxPages
            self.rootFolderId = rootFolderId
            self.updatedAt = updatedAt
            self.id = id
            self.createdAt = createdAt
            self.type = type
            self.pattern = pattern
            self.excludePatterns = excludePatterns
            self.autoDiscover = autoDiscover
            self.status = status
            self.pagesIdentified = pagesIdentified
            self.pagesScraped = pagesScraped
            self.pagesSkipped = pagesSkipped
            self.pagesFailed = pagesFailed
        }
    }
}

extension ElevenLabs.GetCrawlJobResponseModel.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "discovery": .discovery
            case "sitemap": .sitemap
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .discovery: "discovery"
        case .sitemap: "sitemap"
        case .other(let value): value
        }
    }
}

extension ElevenLabs.GetCrawlJobResponseModel.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "queued": .queued
            case "processing": .processing
            case "succeeded": .succeeded
            case "failed": .failed
            case "skipped": .skipped
            case "cancelled": .cancelled
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .queued: "queued"
        case .processing: "processing"
        case .succeeded: "succeeded"
        case .failed: "failed"
        case .skipped: "skipped"
        case .cancelled: "cancelled"
        case .other(let value): value
        }
    }
}

extension ElevenLabs.GetCrawlJobResponseModel {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case discovery
        case sitemap
        case other(String)
    }
}

extension ElevenLabs.GetCrawlJobResponseModel {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case queued
        case processing
        case succeeded
        case failed
        case skipped
        case cancelled
        case other(String)
    }
}
