import Coder_Macros
public import ElevenLabs_Types_1
public import ElevenLabs_Types_2
public import ElevenLabs_Types_4
public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ProjectVideoResponseModel: Hashable, Sendable, JSON.Coded {
        public var videoId: String
        public var filename: String
        public var offsetMs: Int64
        public var durationMs: Int64
        public var volumeGainDb: Double
        public var muted: Bool
        public var width: Int64
        public var height: Int64
        public var codec: String
        public var order: String
        public var createdAtMs: Int64
        public var updatedAtMs: Int64
        public var thumbnailIntervalSeconds: Double
        public var thumbnailSize: [Int64]
        public var thumbnailSheets: [ElevenLabs.ProjectVideoThumbnailSheetResponseModel]
        public var startTimeMs: Int64
        @Absent(ElevenLabs.ProjectVideoResponseModel.TypeValue.video)
        public let type: ElevenLabs.ProjectVideoResponseModel.TypeValue
        public var previewJobProgress: Double
        public var signedUrl: String?
        public var signedPreviewUrl: String?
        public var fadeInMs: Int64?
        public var fadeOutMs: Int64?
        public var error: String?
        public var endTimeMs: Int64?
        public var assetPreviewSignedUrl: String?
        public var sourceVideoId: String?
        public var sourceAssetId: String?
        public var sourcePlatformAssetId: String?
        public var pendingBlocksMetadata: ElevenLabs.PendingBlocksMetadataModel?
        public var pendingExternalAudiosMetadata: ElevenLabs.PendingExternalAudiosMetadataModel?
        public var speechImported: Bool?
        public var pendingTask: ElevenLabs.PendingClipTask?
        public var audioTrackReady: Bool?
        public var exportFormatReady: Bool?
        public var currentSnapshotId: String?
        public var sourceContext: ElevenLabs.GenerationSourceContext?
        public var analysis: ElevenLabs.VideoAnalysis?
        public var transcription: ElevenLabs.AssetTranscription?
        public var canvasPlacement: ElevenLabs.CanvasPlacement?
        public var animation: ElevenLabs.ClipAnimation?
        public var playbackSpeed: Double?
        public var opacity: Double?
        public var trackId: String?
        public var importSpeechProgress: Double?

        @inline(never)
        public init(
            videoId: String,
            filename: String,
            offsetMs: Int64,
            durationMs: Int64,
            volumeGainDb: Double,
            muted: Bool,
            width: Int64,
            height: Int64,
            codec: String,
            order: String,
            createdAtMs: Int64,
            updatedAtMs: Int64,
            thumbnailIntervalSeconds: Double,
            thumbnailSize: [Int64],
            thumbnailSheets: [ElevenLabs.ProjectVideoThumbnailSheetResponseModel],
            startTimeMs: Int64,
            previewJobProgress: Double,
            signedUrl: String? = nil,
            signedPreviewUrl: String? = nil,
            fadeInMs: Int64? = nil,
            fadeOutMs: Int64? = nil,
            error: String? = nil,
            endTimeMs: Int64? = nil,
            assetPreviewSignedUrl: String? = nil,
            sourceVideoId: String? = nil,
            sourceAssetId: String? = nil,
            sourcePlatformAssetId: String? = nil,
            pendingBlocksMetadata: ElevenLabs.PendingBlocksMetadataModel? = nil,
            pendingExternalAudiosMetadata: ElevenLabs.PendingExternalAudiosMetadataModel? = nil,
            speechImported: Bool? = nil,
            pendingTask: ElevenLabs.PendingClipTask? = nil,
            audioTrackReady: Bool? = nil,
            exportFormatReady: Bool? = nil,
            currentSnapshotId: String? = nil,
            sourceContext: ElevenLabs.GenerationSourceContext? = nil,
            analysis: ElevenLabs.VideoAnalysis? = nil,
            transcription: ElevenLabs.AssetTranscription? = nil,
            canvasPlacement: ElevenLabs.CanvasPlacement? = nil,
            animation: ElevenLabs.ClipAnimation? = nil,
            playbackSpeed: Double? = nil,
            opacity: Double? = nil,
            trackId: String? = nil,
            importSpeechProgress: Double? = nil
        ) {
            self.videoId = videoId
            self.filename = filename
            self.offsetMs = offsetMs
            self.durationMs = durationMs
            self.volumeGainDb = volumeGainDb
            self.muted = muted
            self.width = width
            self.height = height
            self.codec = codec
            self.order = order
            self.createdAtMs = createdAtMs
            self.updatedAtMs = updatedAtMs
            self.thumbnailIntervalSeconds = thumbnailIntervalSeconds
            self.thumbnailSize = thumbnailSize
            self.thumbnailSheets = thumbnailSheets
            self.startTimeMs = startTimeMs
            self.previewJobProgress = previewJobProgress
            self.signedUrl = signedUrl
            self.signedPreviewUrl = signedPreviewUrl
            self.fadeInMs = fadeInMs
            self.fadeOutMs = fadeOutMs
            self.error = error
            self.endTimeMs = endTimeMs
            self.assetPreviewSignedUrl = assetPreviewSignedUrl
            self.sourceVideoId = sourceVideoId
            self.sourceAssetId = sourceAssetId
            self.sourcePlatformAssetId = sourcePlatformAssetId
            self.pendingBlocksMetadata = pendingBlocksMetadata
            self.pendingExternalAudiosMetadata = pendingExternalAudiosMetadata
            self.speechImported = speechImported
            self.pendingTask = pendingTask
            self.audioTrackReady = audioTrackReady
            self.exportFormatReady = exportFormatReady
            self.currentSnapshotId = currentSnapshotId
            self.sourceContext = sourceContext
            self.analysis = analysis
            self.transcription = transcription
            self.canvasPlacement = canvasPlacement
            self.animation = animation
            self.playbackSpeed = playbackSpeed
            self.opacity = opacity
            self.trackId = trackId
            self.importSpeechProgress = importSpeechProgress
            self.type = .video
        }

        private init(
            videoId: String,
            filename: String,
            offsetMs: Int64,
            durationMs: Int64,
            volumeGainDb: Double,
            muted: Bool,
            width: Int64,
            height: Int64,
            codec: String,
            order: String,
            createdAtMs: Int64,
            updatedAtMs: Int64,
            thumbnailIntervalSeconds: Double,
            thumbnailSize: [Int64],
            thumbnailSheets: [ElevenLabs.ProjectVideoThumbnailSheetResponseModel],
            startTimeMs: Int64,
            type: ElevenLabs.ProjectVideoResponseModel.TypeValue,
            previewJobProgress: Double,
            signedUrl: String?,
            signedPreviewUrl: String?,
            fadeInMs: Int64?,
            fadeOutMs: Int64?,
            error: String?,
            endTimeMs: Int64?,
            assetPreviewSignedUrl: String?,
            sourceVideoId: String?,
            sourceAssetId: String?,
            sourcePlatformAssetId: String?,
            pendingBlocksMetadata: ElevenLabs.PendingBlocksMetadataModel?,
            pendingExternalAudiosMetadata: ElevenLabs.PendingExternalAudiosMetadataModel?,
            speechImported: Bool?,
            pendingTask: ElevenLabs.PendingClipTask?,
            audioTrackReady: Bool?,
            exportFormatReady: Bool?,
            currentSnapshotId: String?,
            sourceContext: ElevenLabs.GenerationSourceContext?,
            analysis: ElevenLabs.VideoAnalysis?,
            transcription: ElevenLabs.AssetTranscription?,
            canvasPlacement: ElevenLabs.CanvasPlacement?,
            animation: ElevenLabs.ClipAnimation?,
            playbackSpeed: Double?,
            opacity: Double?,
            trackId: String?,
            importSpeechProgress: Double?
        ) {
            self.videoId = videoId
            self.filename = filename
            self.offsetMs = offsetMs
            self.durationMs = durationMs
            self.volumeGainDb = volumeGainDb
            self.muted = muted
            self.width = width
            self.height = height
            self.codec = codec
            self.order = order
            self.createdAtMs = createdAtMs
            self.updatedAtMs = updatedAtMs
            self.thumbnailIntervalSeconds = thumbnailIntervalSeconds
            self.thumbnailSize = thumbnailSize
            self.thumbnailSheets = thumbnailSheets
            self.startTimeMs = startTimeMs
            self.type = type
            self.previewJobProgress = previewJobProgress
            self.signedUrl = signedUrl
            self.signedPreviewUrl = signedPreviewUrl
            self.fadeInMs = fadeInMs
            self.fadeOutMs = fadeOutMs
            self.error = error
            self.endTimeMs = endTimeMs
            self.assetPreviewSignedUrl = assetPreviewSignedUrl
            self.sourceVideoId = sourceVideoId
            self.sourceAssetId = sourceAssetId
            self.sourcePlatformAssetId = sourcePlatformAssetId
            self.pendingBlocksMetadata = pendingBlocksMetadata
            self.pendingExternalAudiosMetadata = pendingExternalAudiosMetadata
            self.speechImported = speechImported
            self.pendingTask = pendingTask
            self.audioTrackReady = audioTrackReady
            self.exportFormatReady = exportFormatReady
            self.currentSnapshotId = currentSnapshotId
            self.sourceContext = sourceContext
            self.analysis = analysis
            self.transcription = transcription
            self.canvasPlacement = canvasPlacement
            self.animation = animation
            self.playbackSpeed = playbackSpeed
            self.opacity = opacity
            self.trackId = trackId
            self.importSpeechProgress = importSpeechProgress
        }
    }
}

extension ElevenLabs.ProjectVideoResponseModel.TypeValue {
    public var description: String { rawValue }
}

extension ElevenLabs.ProjectVideoResponseModel {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case video
    }
}
