public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OrderMediaResponse: Hashable, Sendable, JSON.Coded {
        public var mediaId: String
        public var name: String
        public var contentType: String
        public var signedUrl: String
        public var language: String?

        public init(mediaId: String, name: String, contentType: String, signedUrl: String, language: String? = nil) {
            self.mediaId = mediaId
            self.name = name
            self.contentType = contentType
            self.signedUrl = signedUrl
            self.language = language
        }
    }
}

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CreateOrderRequest: Hashable, Sendable, JSON.Coded {
        public var sandbox: Bool?

        public init(sandbox: Bool? = nil) {
            self.sandbox = sandbox
        }
    }
}
