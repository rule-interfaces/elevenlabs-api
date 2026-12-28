public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DeliverableInfo: Hashable, Sendable, JSON.Coded {
        public var signedUrl: String
        public var contentType: String
        public var name: String
        public var version: Int64?

        public init(signedUrl: String, contentType: String, name: String, version: Int64? = nil) {
            self.signedUrl = signedUrl
            self.contentType = contentType
            self.name = name
            self.version = version
        }
    }
}
