public import ElevenLabs_Types_1
public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CreateCrawlJobResponseModel: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var type: ElevenLabs.CreateCrawlJobResponseModel.TypeValue
        public var rootFolderId: String
        public var status: String
        public var createdAt: Int64
        public var folderPath: [ElevenLabs.KnowledgeBaseFolderPathSegmentSummaryResponseModel]?

        public init(
            id: String,
            type: ElevenLabs.CreateCrawlJobResponseModel.TypeValue,
            rootFolderId: String,
            status: String,
            createdAt: Int64,
            folderPath: [ElevenLabs.KnowledgeBaseFolderPathSegmentSummaryResponseModel]? = nil
        ) {
            self.id = id
            self.type = type
            self.rootFolderId = rootFolderId
            self.status = status
            self.createdAt = createdAt
            self.folderPath = folderPath
        }
    }
}

extension ElevenLabs.CreateCrawlJobResponseModel.TypeValue {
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

extension ElevenLabs.CreateCrawlJobResponseModel {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case discovery
        case sitemap
        case other(String)
    }
}
