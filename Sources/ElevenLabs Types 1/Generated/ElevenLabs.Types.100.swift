public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ConversationTokenResponseModel: Hashable, Sendable, JSON.Coded {
        public var agentId: String
        public var conversationToken: String
        public var purpose: ElevenLabs.ConversationTokenResponseModel.Purpose
        public var expirationTimeUnixSecs: Int64?
        public var conversationId: String?
        public var tokenRequesterUserId: String?

        public init(
            agentId: String,
            conversationToken: String,
            purpose: ElevenLabs.ConversationTokenResponseModel.Purpose,
            expirationTimeUnixSecs: Int64? = nil,
            conversationId: String? = nil,
            tokenRequesterUserId: String? = nil
        ) {
            self.agentId = agentId
            self.conversationToken = conversationToken
            self.purpose = purpose
            self.expirationTimeUnixSecs = expirationTimeUnixSecs
            self.conversationId = conversationId
            self.tokenRequesterUserId = tokenRequesterUserId
        }
    }
}

extension ElevenLabs.ConversationTokenResponseModel.Purpose {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "signed_url": .signedUrl
            case "shareable_link": .shareableLink
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .signedUrl: "signed_url"
        case .shareableLink: "shareable_link"
        case .other(let value): value
        }
    }
}

extension ElevenLabs.ConversationTokenResponseModel {
    public enum Purpose: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case signedUrl
        case shareableLink
        case other(String)
    }
}
