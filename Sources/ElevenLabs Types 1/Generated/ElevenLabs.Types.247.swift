import Coder_Macros
public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ConversationHistoryTranscriptToolCallWebhookDetails: Hashable, Sendable, JSON.Coded {
        @Absent(ElevenLabs.ConversationHistoryTranscriptToolCallWebhookDetails.TypeValue.webhook)
        public let type: ElevenLabs.ConversationHistoryTranscriptToolCallWebhookDetails.TypeValue
        public var method: String
        public var url: String
        public var headers: [String: String]?
        public var pathParams: [String: String]?
        public var queryParams: [String: String]?
        public var body: String?

        public init(method: String, url: String, headers: [String: String]? = nil, pathParams: [String: String]? = nil, queryParams: [String: String]? = nil, body: String? = nil) {
            self.method = method
            self.url = url
            self.headers = headers
            self.pathParams = pathParams
            self.queryParams = queryParams
            self.body = body
            self.type = .webhook
        }

        private init(
            type: ElevenLabs.ConversationHistoryTranscriptToolCallWebhookDetails.TypeValue,
            method: String,
            url: String,
            headers: [String: String]?,
            pathParams: [String: String]?,
            queryParams: [String: String]?,
            body: String?
        ) {
            self.type = type
            self.method = method
            self.url = url
            self.headers = headers
            self.pathParams = pathParams
            self.queryParams = queryParams
            self.body = body
        }
    }
}

extension ElevenLabs.ConversationHistoryTranscriptToolCallWebhookDetails.TypeValue {
    public var description: String { rawValue }
}

extension ElevenLabs.ConversationHistoryTranscriptToolCallWebhookDetails {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case webhook
    }
}
