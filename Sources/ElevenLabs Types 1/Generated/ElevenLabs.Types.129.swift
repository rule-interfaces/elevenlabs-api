public import Coder
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ExternalFileSyncInfo: Hashable, Sendable, JSON.Coded {
        public var type: ElevenLabs.ExternalFileSyncInfo.TypeValue
        public var sourceEntityId: String
        public var integrationConnectionId: String
        public var sourceParentEntityId: String
        public var sourceMimeType: String
        public var sourceModifiedTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var rootFolderId: String?

        public init(
            type: ElevenLabs.ExternalFileSyncInfo.TypeValue,
            sourceEntityId: String,
            integrationConnectionId: String,
            sourceParentEntityId: String,
            sourceMimeType: String,
            sourceModifiedTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            rootFolderId: String? = nil
        ) {
            self.type = type
            self.sourceEntityId = sourceEntityId
            self.integrationConnectionId = integrationConnectionId
            self.sourceParentEntityId = sourceParentEntityId
            self.sourceMimeType = sourceMimeType
            self.sourceModifiedTime = sourceModifiedTime
            self.rootFolderId = rootFolderId
        }
    }
}

extension ElevenLabs.ExternalFileSyncInfo.TypeValue {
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

extension ElevenLabs.ExternalFileSyncInfo {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case googleDrive
        case sharepoint
        case other(String)
    }
}
