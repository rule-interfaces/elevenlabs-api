public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct KbExternalSyncJob: Hashable, Sendable, JSON.Coded {
        public var type: ElevenLabs.KbExternalSyncJob.TypeValue
        public var folderId: String
        public var integrationConnectionId: String
        public var triggeredBy: ElevenLabs.KbExternalSyncJob.TriggeredBy
        public var updatedAt: Int64
        public var id: String
        public var createdAt: Int64
        public var status: ElevenLabs.KbExternalSyncJob.Status?
        public var syncType: ElevenLabs.KbExternalSyncJob.SyncType?
        public var itemsIdentified: Int64?
        public var itemsProcessed: Int64?
        public var errorMessage: String?
        public var startedAt: Int64?
        public var completedAt: Int64?

        public init(
            type: ElevenLabs.KbExternalSyncJob.TypeValue,
            folderId: String,
            integrationConnectionId: String,
            triggeredBy: ElevenLabs.KbExternalSyncJob.TriggeredBy,
            updatedAt: Int64,
            id: String,
            createdAt: Int64,
            status: ElevenLabs.KbExternalSyncJob.Status? = nil,
            syncType: ElevenLabs.KbExternalSyncJob.SyncType? = nil,
            itemsIdentified: Int64? = nil,
            itemsProcessed: Int64? = nil,
            errorMessage: String? = nil,
            startedAt: Int64? = nil,
            completedAt: Int64? = nil
        ) {
            self.type = type
            self.folderId = folderId
            self.integrationConnectionId = integrationConnectionId
            self.triggeredBy = triggeredBy
            self.updatedAt = updatedAt
            self.id = id
            self.createdAt = createdAt
            self.status = status
            self.syncType = syncType
            self.itemsIdentified = itemsIdentified
            self.itemsProcessed = itemsProcessed
            self.errorMessage = errorMessage
            self.startedAt = startedAt
            self.completedAt = completedAt
        }
    }
}

extension ElevenLabs.KbExternalSyncJob.TypeValue {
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

extension ElevenLabs.KbExternalSyncJob.TriggeredBy {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "on_demand": .onDemand
            case "on_connect": .onConnect
            case "auto": .auto
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .onDemand: "on_demand"
        case .onConnect: "on_connect"
        case .auto: "auto"
        case .other(let value): value
        }
    }
}

extension ElevenLabs.KbExternalSyncJob.Status {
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

extension ElevenLabs.KbExternalSyncJob.SyncType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "full": .full
            case "incremental": .incremental
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .full: "full"
        case .incremental: "incremental"
        case .other(let value): value
        }
    }
}

extension ElevenLabs.KbExternalSyncJob {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case googleDrive
        case sharepoint
        case other(String)
    }
}

extension ElevenLabs.KbExternalSyncJob {
    public enum TriggeredBy: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case onDemand
        case onConnect
        case auto
        case other(String)
    }
}

extension ElevenLabs.KbExternalSyncJob {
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

extension ElevenLabs.KbExternalSyncJob {
    public enum SyncType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case full
        case incremental
        case other(String)
    }
}
