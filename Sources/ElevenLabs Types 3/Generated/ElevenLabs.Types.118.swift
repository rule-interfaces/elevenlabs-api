public import ElevenLabs_Types_1
public import ElevenLabs_Types_2
public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct HttpRequestModel: Hashable, Sendable, JSON.Coded {
        public var httpMethod: String
        public var url: ElevenLabs.UrlModel
        public var userAgent: String?
        public var xForwardedFor: [String]?

        public init(httpMethod: String, url: ElevenLabs.UrlModel, userAgent: String? = nil, xForwardedFor: [String]? = nil) {
            self.httpMethod = httpMethod
            self.url = url
            self.userAgent = userAgent
            self.xForwardedFor = xForwardedFor
        }
    }
}
