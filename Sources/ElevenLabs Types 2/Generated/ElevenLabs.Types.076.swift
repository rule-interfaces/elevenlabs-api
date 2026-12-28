public import ElevenLabs_Types_1
public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ReceptionKnowledgeSource: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var sourceType: ElevenLabs.ReceptionKnowledgeSource.SourceType?
        public var sourceUrl: String?
        public var lastScrapedAtUnix: Int64?
        public var originalFilename: String?
        public var contentType: String?
        public var fileSizeBytes: Int64?
        public var status: ElevenLabs.ReceptionKnowledgeSource.Status?
        public var errorMessage: String?
        public var failureReason: ElevenLabs.ReceptionKnowledgeSource.FailureReason?
        public var crawlEntireSite: Bool?
        public var scrapedPagesCount: Int64?
        public var contentPreview: String?
        public var processingStartedAtUnix: Int64?
        public var createdAtUnix: Int64?
        public var updatedAtUnix: Int64?

        public init(
            id: String,
            sourceType: ElevenLabs.ReceptionKnowledgeSource.SourceType? = nil,
            sourceUrl: String? = nil,
            lastScrapedAtUnix: Int64? = nil,
            originalFilename: String? = nil,
            contentType: String? = nil,
            fileSizeBytes: Int64? = nil,
            status: ElevenLabs.ReceptionKnowledgeSource.Status? = nil,
            errorMessage: String? = nil,
            failureReason: ElevenLabs.ReceptionKnowledgeSource.FailureReason? = nil,
            crawlEntireSite: Bool? = nil,
            scrapedPagesCount: Int64? = nil,
            contentPreview: String? = nil,
            processingStartedAtUnix: Int64? = nil,
            createdAtUnix: Int64? = nil,
            updatedAtUnix: Int64? = nil
        ) {
            self.id = id
            self.sourceType = sourceType
            self.sourceUrl = sourceUrl
            self.lastScrapedAtUnix = lastScrapedAtUnix
            self.originalFilename = originalFilename
            self.contentType = contentType
            self.fileSizeBytes = fileSizeBytes
            self.status = status
            self.errorMessage = errorMessage
            self.failureReason = failureReason
            self.crawlEntireSite = crawlEntireSite
            self.scrapedPagesCount = scrapedPagesCount
            self.contentPreview = contentPreview
            self.processingStartedAtUnix = processingStartedAtUnix
            self.createdAtUnix = createdAtUnix
            self.updatedAtUnix = updatedAtUnix
        }
    }
}

extension ElevenLabs.ReceptionKnowledgeSource.SourceType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "file": .file
            case "url": .url
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .file: "file"
        case .url: "url"
        case .other(let value): value
        }
    }
}

extension ElevenLabs.ReceptionKnowledgeSource.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "processing": .processing
            case "ready": .ready
            case "error": .error
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .processing: "processing"
        case .ready: "ready"
        case .error: "error"
        case .other(let value): value
        }
    }
}

extension ElevenLabs.ReceptionKnowledgeSource.FailureReason {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "blocked_url": .blockedUrl
            case "dns_failure": .dnsFailure
            case "host_unreachable": .hostUnreachable
            case "access_refused": .accessRefused
            case "crawl_timeout": .crawlTimeout
            case "no_pages": .noPages
            case "no_content": .noContent
            case "upstream_timeout": .upstreamTimeout
            case "upstream_error": .upstreamError
            case "unknown": .unknown
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .blockedUrl: "blocked_url"
        case .dnsFailure: "dns_failure"
        case .hostUnreachable: "host_unreachable"
        case .accessRefused: "access_refused"
        case .crawlTimeout: "crawl_timeout"
        case .noPages: "no_pages"
        case .noContent: "no_content"
        case .upstreamTimeout: "upstream_timeout"
        case .upstreamError: "upstream_error"
        case .unknown: "unknown"
        case .other(let value): value
        }
    }
}

extension ElevenLabs.ReceptionKnowledgeSource {
    public enum SourceType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case file
        case url
        case other(String)
    }
}

extension ElevenLabs.ReceptionKnowledgeSource {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case processing
        case ready
        case error
        case other(String)
    }
}

extension ElevenLabs.ReceptionKnowledgeSource {
    public enum FailureReason: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case blockedUrl
        case dnsFailure
        case hostUnreachable
        case accessRefused
        case crawlTimeout
        case noPages
        case noContent
        case upstreamTimeout
        case upstreamError
        case unknown
        case other(String)
    }
}
