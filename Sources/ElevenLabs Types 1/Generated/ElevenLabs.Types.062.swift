public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AttentionView: Hashable, Sendable, JSON.Coded {
        public var attentionId: String
        public var campaignId: String
        public var reason: String
        public var detail: String
        public var status: ElevenLabs.AttentionView.Status
        public var retryable: Bool
        public var createdAtUnix: Int64
        public var updatedAtUnix: Int64
        public var resolution: String?

        public init(
            attentionId: String,
            campaignId: String,
            reason: String,
            detail: String,
            status: ElevenLabs.AttentionView.Status,
            retryable: Bool,
            createdAtUnix: Int64,
            updatedAtUnix: Int64,
            resolution: String? = nil
        ) {
            self.attentionId = attentionId
            self.campaignId = campaignId
            self.reason = reason
            self.detail = detail
            self.status = status
            self.retryable = retryable
            self.createdAtUnix = createdAtUnix
            self.updatedAtUnix = updatedAtUnix
            self.resolution = resolution
        }
    }
}

extension ElevenLabs.AttentionView.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "open": .open
            case "resolved": .resolved
            case "retrying": .retrying
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .open: "open"
        case .resolved: "resolved"
        case .retrying: "retrying"
        case .other(let value): value
        }
    }
}

extension ElevenLabs.AttentionView {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case open
        case resolved
        case retrying
        case other(String)
    }
}
