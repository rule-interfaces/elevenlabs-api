public import ElevenLabs_Types_1
public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ProjectVideoThumbnailSheetResponseModel: Hashable, Sendable, JSON.Coded {
        public var startThumbnailIndex: Int64
        public var thumbnailCount: Int64
        public var signedCloudUrl: String

        public init(startThumbnailIndex: Int64, thumbnailCount: Int64, signedCloudUrl: String) {
            self.startThumbnailIndex = startThumbnailIndex
            self.thumbnailCount = thumbnailCount
            self.signedCloudUrl = signedCloudUrl
        }
    }
}
