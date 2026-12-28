public import ElevenLabs_Types_1
public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SegmentUpdateResponse: Hashable, Sendable, JSON.Coded {
        public var version: Int64

        public init(version: Int64) {
            self.version = version
        }
    }
}

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SegmentDeleteResponse: Hashable, Sendable, JSON.Coded {
        public var version: Int64

        public init(version: Int64) {
            self.version = version
        }
    }
}

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SegmentMigrationResponse: Hashable, Sendable, JSON.Coded {
        public var version: Int64

        public init(version: Int64) {
            self.version = version
        }
    }
}

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SegmentTranscriptionResponse: Hashable, Sendable, JSON.Coded {
        public var version: Int64

        public init(version: Int64) {
            self.version = version
        }
    }
}
