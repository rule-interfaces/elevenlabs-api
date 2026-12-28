public import ElevenLabs_Types_1
public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SegmentCreateResponse: Hashable, Sendable, JSON.Coded {
        public var version: Int64
        public var newSegment: String

        public init(version: Int64, newSegment: String) {
            self.version = version
            self.newSegment = newSegment
        }
    }
}

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SpeakerUpdatedResponse: Hashable, Sendable, JSON.Coded {
        public var version: Int64

        public init(version: Int64) {
            self.version = version
        }
    }
}

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SpeakerCreatedResponse: Hashable, Sendable, JSON.Coded {
        public var version: Int64
        public var speakerId: String

        public init(version: Int64, speakerId: String) {
            self.version = version
            self.speakerId = speakerId
        }
    }
}
