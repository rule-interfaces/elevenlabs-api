public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MediaGenerationInProgressResponse: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var status: ElevenLabs.MediaGenerationInProgressResponse.Status

        public init(id: String, status: ElevenLabs.MediaGenerationInProgressResponse.Status) {
            self.id = id
            self.status = status
        }
    }
}

extension ElevenLabs.MediaGenerationInProgressResponse.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "pending": .pending
            case "generating": .generating
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .pending: "pending"
        case .generating: "generating"
        case .other(let value): value
        }
    }
}

extension ElevenLabs.MediaGenerationInProgressResponse {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case pending
        case generating
        case other(String)
    }
}
