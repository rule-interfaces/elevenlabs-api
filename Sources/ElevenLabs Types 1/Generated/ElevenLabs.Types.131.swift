public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ExternalFolderSyncInfo: Hashable, Sendable, JSON.Coded {
        public var type: ElevenLabs.ExternalFolderSyncInfo.TypeValue
        public var sourceEntityId: String
        public var integrationConnectionId: String
        public var rootFolderId: String?
        public var syncCursor: String?
        public var lastSyncAt: Int64?

        public init(
            type: ElevenLabs.ExternalFolderSyncInfo.TypeValue,
            sourceEntityId: String,
            integrationConnectionId: String,
            rootFolderId: String? = nil,
            syncCursor: String? = nil,
            lastSyncAt: Int64? = nil
        ) {
            self.type = type
            self.sourceEntityId = sourceEntityId
            self.integrationConnectionId = integrationConnectionId
            self.rootFolderId = rootFolderId
            self.syncCursor = syncCursor
            self.lastSyncAt = lastSyncAt
        }
    }
}

extension ElevenLabs.ExternalFolderSyncInfo.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "google_drive": .googleDrive
            case "sharepoint": .sharepoint
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .googleDrive: "google_drive"
        case .sharepoint: "sharepoint"
        case .other(let value): value
        }
    }
}

extension ElevenLabs.ExternalFolderSyncInfo {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case googleDrive
        case sharepoint
        case other(String)
    }
}
