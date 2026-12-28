public import ElevenLabs_Types_1
public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UrlModel: Hashable, Sendable, JSON.Coded {
        public var urlString: String?
        public var scheme: String?
        public var hostname: String?
        public var port: Int64?
        public var path: String?
        public var queryString: String?

        public init(urlString: String? = nil, scheme: String? = nil, hostname: String? = nil, port: Int64? = nil, path: String? = nil, queryString: String? = nil) {
            self.urlString = urlString
            self.scheme = scheme
            self.hostname = hostname
            self.port = port
            self.path = path
            self.queryString = queryString
        }
    }
}
