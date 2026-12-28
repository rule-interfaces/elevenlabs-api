import Coder_Macros
public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ExpiresAfter: Hashable, Sendable, JSON.Coded {
        @Absent(ElevenLabs.ExpiresAfter.Anchor.createdAt)
        public let anchor: ElevenLabs.ExpiresAfter.Anchor
        public var seconds: Int64

        public init(seconds: Int64) {
            self.seconds = seconds
            self.anchor = .createdAt
        }

        private init(anchor: ElevenLabs.ExpiresAfter.Anchor, seconds: Int64) {
            self.anchor = anchor
            self.seconds = seconds
        }
    }
}

extension ElevenLabs.ExpiresAfter.Anchor {
    public var description: String { rawValue }
}

extension ElevenLabs.ExpiresAfter {
    public enum Anchor: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case createdAt = "created_at"
    }
}
