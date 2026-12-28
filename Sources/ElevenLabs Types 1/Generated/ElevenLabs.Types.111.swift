import Coder_Macros
public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MergeProposalComment: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var userId: String
        public var body: String
        public var createdAt: Int64

        public init(id: String, userId: String, body: String, createdAt: Int64) {
            self.id = id
            self.userId = userId
            self.body = body
            self.createdAt = createdAt
        }
    }
}

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OpenOutcome: Hashable, Sendable, JSON.Coded {
        @Absent(ElevenLabs.OpenOutcome.Status.open)
        public let status: ElevenLabs.OpenOutcome.Status

        public init() {
            self.status = .open
        }

        private init(status: ElevenLabs.OpenOutcome.Status) {
            self.status = status
        }
    }
}

extension ElevenLabs.OpenOutcome.Status {
    public var description: String { rawValue }
}

extension ElevenLabs.OpenOutcome {
    public enum Status: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case open
    }
}
