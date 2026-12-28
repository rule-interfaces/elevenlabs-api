import Coder_Macros
public import ElevenLabs_Types_1
public import ElevenLabs_Types_2
public import ElevenLabs_Types_4
public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ProjectExternalAudioResponseModel: Hashable, Sendable, JSON.Coded {
        public var externalAudioId: String
        public var filename: String
        public var offsetMs: Int64
        public var durationMs: Int64
        public var startTimeMs: Int64
        public var order: String
        public var trackId: String
        public var createdAtMs: Int64
        public var updatedAtMs: Int64
        @Absent(ElevenLabs.ProjectExternalAudioResponseModel.TypeValue.audio)
        public let type: ElevenLabs.ProjectExternalAudioResponseModel.TypeValue
        public var signedUrl: String?
        public var endTimeMs: Int64?
        public var volumeGainDb: Double?
        public var muted: Bool?
        public var fadeInMs: Int64?
        public var fadeOutMs: Int64?
        public var sourceExternalAudioId: String?
        public var sourceAssetId: String?
        public var sourcePlatformAssetId: String?
        public var pendingBlocksMetadata: ElevenLabs.PendingBlocksMetadataModel?
        public var pendingExternalAudiosMetadata: ElevenLabs.PendingExternalAudiosMetadataModel?
        public var speechImported: Bool?
        public var pendingTask: ElevenLabs.PendingClipTask?
        public var error: String?
        public var currentSnapshotId: String?
        public var sourceContext: ElevenLabs.ProjectExternalAudioResponseModel.SourceContext?
        public var analysis: ElevenLabs.AudioAnalysis?
        public var transcription: ElevenLabs.AssetTranscription?
        public var importSpeechProgress: Double?

        @inline(never)
        public init(
            externalAudioId: String,
            filename: String,
            offsetMs: Int64,
            durationMs: Int64,
            startTimeMs: Int64,
            order: String,
            trackId: String,
            createdAtMs: Int64,
            updatedAtMs: Int64,
            signedUrl: String? = nil,
            endTimeMs: Int64? = nil,
            volumeGainDb: Double? = nil,
            muted: Bool? = nil,
            fadeInMs: Int64? = nil,
            fadeOutMs: Int64? = nil,
            sourceExternalAudioId: String? = nil,
            sourceAssetId: String? = nil,
            sourcePlatformAssetId: String? = nil,
            pendingBlocksMetadata: ElevenLabs.PendingBlocksMetadataModel? = nil,
            pendingExternalAudiosMetadata: ElevenLabs.PendingExternalAudiosMetadataModel? = nil,
            speechImported: Bool? = nil,
            pendingTask: ElevenLabs.PendingClipTask? = nil,
            error: String? = nil,
            currentSnapshotId: String? = nil,
            sourceContext: ElevenLabs.ProjectExternalAudioResponseModel.SourceContext? = nil,
            analysis: ElevenLabs.AudioAnalysis? = nil,
            transcription: ElevenLabs.AssetTranscription? = nil,
            importSpeechProgress: Double? = nil
        ) {
            self.externalAudioId = externalAudioId
            self.filename = filename
            self.offsetMs = offsetMs
            self.durationMs = durationMs
            self.startTimeMs = startTimeMs
            self.order = order
            self.trackId = trackId
            self.createdAtMs = createdAtMs
            self.updatedAtMs = updatedAtMs
            self.signedUrl = signedUrl
            self.endTimeMs = endTimeMs
            self.volumeGainDb = volumeGainDb
            self.muted = muted
            self.fadeInMs = fadeInMs
            self.fadeOutMs = fadeOutMs
            self.sourceExternalAudioId = sourceExternalAudioId
            self.sourceAssetId = sourceAssetId
            self.sourcePlatformAssetId = sourcePlatformAssetId
            self.pendingBlocksMetadata = pendingBlocksMetadata
            self.pendingExternalAudiosMetadata = pendingExternalAudiosMetadata
            self.speechImported = speechImported
            self.pendingTask = pendingTask
            self.error = error
            self.currentSnapshotId = currentSnapshotId
            self.sourceContext = sourceContext
            self.analysis = analysis
            self.transcription = transcription
            self.importSpeechProgress = importSpeechProgress
            self.type = .audio
        }

        private init(
            externalAudioId: String,
            filename: String,
            offsetMs: Int64,
            durationMs: Int64,
            startTimeMs: Int64,
            order: String,
            trackId: String,
            createdAtMs: Int64,
            updatedAtMs: Int64,
            type: ElevenLabs.ProjectExternalAudioResponseModel.TypeValue,
            signedUrl: String?,
            endTimeMs: Int64?,
            volumeGainDb: Double?,
            muted: Bool?,
            fadeInMs: Int64?,
            fadeOutMs: Int64?,
            sourceExternalAudioId: String?,
            sourceAssetId: String?,
            sourcePlatformAssetId: String?,
            pendingBlocksMetadata: ElevenLabs.PendingBlocksMetadataModel?,
            pendingExternalAudiosMetadata: ElevenLabs.PendingExternalAudiosMetadataModel?,
            speechImported: Bool?,
            pendingTask: ElevenLabs.PendingClipTask?,
            error: String?,
            currentSnapshotId: String?,
            sourceContext: ElevenLabs.ProjectExternalAudioResponseModel.SourceContext?,
            analysis: ElevenLabs.AudioAnalysis?,
            transcription: ElevenLabs.AssetTranscription?,
            importSpeechProgress: Double?
        ) {
            self.externalAudioId = externalAudioId
            self.filename = filename
            self.offsetMs = offsetMs
            self.durationMs = durationMs
            self.startTimeMs = startTimeMs
            self.order = order
            self.trackId = trackId
            self.createdAtMs = createdAtMs
            self.updatedAtMs = updatedAtMs
            self.type = type
            self.signedUrl = signedUrl
            self.endTimeMs = endTimeMs
            self.volumeGainDb = volumeGainDb
            self.muted = muted
            self.fadeInMs = fadeInMs
            self.fadeOutMs = fadeOutMs
            self.sourceExternalAudioId = sourceExternalAudioId
            self.sourceAssetId = sourceAssetId
            self.sourcePlatformAssetId = sourcePlatformAssetId
            self.pendingBlocksMetadata = pendingBlocksMetadata
            self.pendingExternalAudiosMetadata = pendingExternalAudiosMetadata
            self.speechImported = speechImported
            self.pendingTask = pendingTask
            self.error = error
            self.currentSnapshotId = currentSnapshotId
            self.sourceContext = sourceContext
            self.analysis = analysis
            self.transcription = transcription
            self.importSpeechProgress = importSpeechProgress
        }
    }
}

extension ElevenLabs.ProjectExternalAudioResponseModel.SourceContext {
    public static var coder: ElevenLabs.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["source_type"] == .string("song") { return .songSourceContext(try ElevenLabs.SongSourceContext.coder.parse(json: json)) }
                if json.isObject && json["source_type"] == .string("music_explore_song") {
                    return .musicExploreSongSourceContext(try ElevenLabs.MusicExploreSongSourceContext.coder.parse(json: json))
                }
                if json.isObject && json["source_type"] == .string("sfx") { return .sfxSourceContext(try ElevenLabs.SfxSourceContext.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .songSourceContext(let value): try ElevenLabs.SongSourceContext.coder.json(value)
                case .musicExploreSongSourceContext(let value): try ElevenLabs.MusicExploreSongSourceContext.coder.json(value)
                case .sfxSourceContext(let value): try ElevenLabs.SfxSourceContext.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension ElevenLabs.ProjectExternalAudioResponseModel.TypeValue {
    public var description: String { rawValue }
}

extension ElevenLabs.ProjectExternalAudioResponseModel {
    public enum SourceContext: Hashable, Sendable, JSON.Coded {
        indirect case songSourceContext(ElevenLabs.SongSourceContext)
        indirect case musicExploreSongSourceContext(ElevenLabs.MusicExploreSongSourceContext)
        indirect case sfxSourceContext(ElevenLabs.SfxSourceContext)
        case other(JSON)
    }
}

extension ElevenLabs.ProjectExternalAudioResponseModel {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case audio
    }
}
