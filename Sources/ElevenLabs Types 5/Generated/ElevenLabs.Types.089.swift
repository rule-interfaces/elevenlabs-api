import Coder_Macros
public import ElevenLabs_Types_1
public import ElevenLabs_Types_4
public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ProjectImageResponseModel: Hashable, Sendable, JSON.Coded {
        public var imageId: String
        public var filename: String
        @Absent(ElevenLabs.ProjectImageResponseModel.TypeValue.image)
        public let type: ElevenLabs.ProjectImageResponseModel.TypeValue
        @Absent(ElevenLabs.ProjectImageResponseModel.Source.upload)
        public let source: ElevenLabs.ProjectImageResponseModel.Source
        public var fileSizeBytes: Int64
        public var width: Int64
        public var height: Int64
        public var offsetMs: Int64
        public var durationMs: Int64
        public var order: String
        public var canvasPlacement: ElevenLabs.CanvasPlacement
        public var createdAtMs: Int64
        public var updatedAtMs: Int64
        public var signedUrl: String?
        public var thumbnailSignedUrl: String?
        public var trackId: String?
        public var animation: ElevenLabs.ClipAnimation?
        public var opacity: Double?
        public var currentSnapshotId: String?
        public var sourceAssetId: String?
        public var sourcePlatformAssetId: String?
        public var error: String?
        public var pendingTask: ElevenLabs.PendingClipTask?
        public var analysis: ElevenLabs.ImageAnalysis?

        @inline(never)
        public init(
            imageId: String,
            filename: String,
            fileSizeBytes: Int64,
            width: Int64,
            height: Int64,
            offsetMs: Int64,
            durationMs: Int64,
            order: String,
            canvasPlacement: ElevenLabs.CanvasPlacement,
            createdAtMs: Int64,
            updatedAtMs: Int64,
            signedUrl: String? = nil,
            thumbnailSignedUrl: String? = nil,
            trackId: String? = nil,
            animation: ElevenLabs.ClipAnimation? = nil,
            opacity: Double? = nil,
            currentSnapshotId: String? = nil,
            sourceAssetId: String? = nil,
            sourcePlatformAssetId: String? = nil,
            error: String? = nil,
            pendingTask: ElevenLabs.PendingClipTask? = nil,
            analysis: ElevenLabs.ImageAnalysis? = nil
        ) {
            self.imageId = imageId
            self.filename = filename
            self.fileSizeBytes = fileSizeBytes
            self.width = width
            self.height = height
            self.offsetMs = offsetMs
            self.durationMs = durationMs
            self.order = order
            self.canvasPlacement = canvasPlacement
            self.createdAtMs = createdAtMs
            self.updatedAtMs = updatedAtMs
            self.signedUrl = signedUrl
            self.thumbnailSignedUrl = thumbnailSignedUrl
            self.trackId = trackId
            self.animation = animation
            self.opacity = opacity
            self.currentSnapshotId = currentSnapshotId
            self.sourceAssetId = sourceAssetId
            self.sourcePlatformAssetId = sourcePlatformAssetId
            self.error = error
            self.pendingTask = pendingTask
            self.analysis = analysis
            self.type = .image
            self.source = .upload
        }

        private init(
            imageId: String,
            filename: String,
            type: ElevenLabs.ProjectImageResponseModel.TypeValue,
            source: ElevenLabs.ProjectImageResponseModel.Source,
            fileSizeBytes: Int64,
            width: Int64,
            height: Int64,
            offsetMs: Int64,
            durationMs: Int64,
            order: String,
            canvasPlacement: ElevenLabs.CanvasPlacement,
            createdAtMs: Int64,
            updatedAtMs: Int64,
            signedUrl: String?,
            thumbnailSignedUrl: String?,
            trackId: String?,
            animation: ElevenLabs.ClipAnimation?,
            opacity: Double?,
            currentSnapshotId: String?,
            sourceAssetId: String?,
            sourcePlatformAssetId: String?,
            error: String?,
            pendingTask: ElevenLabs.PendingClipTask?,
            analysis: ElevenLabs.ImageAnalysis?
        ) {
            self.imageId = imageId
            self.filename = filename
            self.type = type
            self.source = source
            self.fileSizeBytes = fileSizeBytes
            self.width = width
            self.height = height
            self.offsetMs = offsetMs
            self.durationMs = durationMs
            self.order = order
            self.canvasPlacement = canvasPlacement
            self.createdAtMs = createdAtMs
            self.updatedAtMs = updatedAtMs
            self.signedUrl = signedUrl
            self.thumbnailSignedUrl = thumbnailSignedUrl
            self.trackId = trackId
            self.animation = animation
            self.opacity = opacity
            self.currentSnapshotId = currentSnapshotId
            self.sourceAssetId = sourceAssetId
            self.sourcePlatformAssetId = sourcePlatformAssetId
            self.error = error
            self.pendingTask = pendingTask
            self.analysis = analysis
        }
    }
}

extension ElevenLabs.ProjectImageResponseModel.TypeValue {
    public var description: String { rawValue }
}

extension ElevenLabs.ProjectImageResponseModel.Source {
    public var description: String { rawValue }
}

extension ElevenLabs.ProjectImageResponseModel {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case image
    }
}

extension ElevenLabs.ProjectImageResponseModel {
    public enum Source: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case upload
    }
}
