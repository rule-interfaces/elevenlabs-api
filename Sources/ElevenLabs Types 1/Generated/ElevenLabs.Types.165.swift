public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MediaGenerationCompletedResponse: Hashable, Sendable, JSON.Coded {
        public var id: String
        public let status: ElevenLabs.MediaGenerationCompletedResponse.Status
        public var contentUrl: String
        public var contentMimeType: String

        public init(id: String, contentUrl: String, contentMimeType: String) {
            self.id = id
            self.contentUrl = contentUrl
            self.contentMimeType = contentMimeType
            self.status = .completed
        }

        private init(id: String, status: ElevenLabs.MediaGenerationCompletedResponse.Status, contentUrl: String, contentMimeType: String) {
            self.id = id
            self.status = status
            self.contentUrl = contentUrl
            self.contentMimeType = contentMimeType
        }
    }
}

extension ElevenLabs.MediaGenerationCompletedResponse.Status {
    public var description: String { rawValue }
}

extension ElevenLabs.MediaGenerationCompletedResponse {
    public enum Status: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case completed
    }
}
