public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AudioIsolationHistoryItemResponseModel: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var createdAtUnix: Int64
        public var format: String
        public var supportsVideo: Bool
        public var processing: Bool
        public var videoProcessingFailed: Bool
        public var title: String?
        public var durationSeconds: Double?
        public var downloadUrl: String?
        public var iconUrl: String?
        public var sourceVideoUrl: String?
        public var previewB64: String?

        public init(
            id: String,
            createdAtUnix: Int64,
            format: String,
            supportsVideo: Bool,
            processing: Bool,
            videoProcessingFailed: Bool,
            title: String? = nil,
            durationSeconds: Double? = nil,
            downloadUrl: String? = nil,
            iconUrl: String? = nil,
            sourceVideoUrl: String? = nil,
            previewB64: String? = nil
        ) {
            self.id = id
            self.createdAtUnix = createdAtUnix
            self.format = format
            self.supportsVideo = supportsVideo
            self.processing = processing
            self.videoProcessingFailed = videoProcessingFailed
            self.title = title
            self.durationSeconds = durationSeconds
            self.downloadUrl = downloadUrl
            self.iconUrl = iconUrl
            self.sourceVideoUrl = sourceVideoUrl
            self.previewB64 = previewB64
        }
    }
}
