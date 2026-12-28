import Coder_Macros
public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MergedOutcome: Hashable, Sendable, JSON.Coded {
        @Absent(ElevenLabs.MergedOutcome.Status.merged)
        public let status: ElevenLabs.MergedOutcome.Status
        public var versionId: String
        public var at: Int64
        public var byUserId: String?

        public init(versionId: String, at: Int64, byUserId: String? = nil) {
            self.versionId = versionId
            self.at = at
            self.byUserId = byUserId
            self.status = .merged
        }

        private init(status: ElevenLabs.MergedOutcome.Status, versionId: String, at: Int64, byUserId: String?) {
            self.status = status
            self.versionId = versionId
            self.at = at
            self.byUserId = byUserId
        }
    }
}

extension ElevenLabs.MergedOutcome.Status {
    public var description: String { rawValue }
}

extension ElevenLabs.MergedOutcome {
    public enum Status: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case merged
    }
}
