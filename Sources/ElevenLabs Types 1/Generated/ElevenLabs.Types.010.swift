public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DubbingRenderResponseModel: Hashable, Sendable, JSON.Coded {
        public var version: Int64
        public var renderId: String

        public init(version: Int64, renderId: String) {
            self.version = version
            self.renderId = renderId
        }
    }
}

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LanguageAddedResponse: Hashable, Sendable, JSON.Coded {
        public var version: Int64

        public init(version: Int64) {
            self.version = version
        }
    }
}

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DoDubbingResponseModel: Hashable, Sendable, JSON.Coded {
        public var dubbingId: String
        public var expectedDurationSec: Double

        public init(dubbingId: String, expectedDurationSec: Double) {
            self.dubbingId = dubbingId
            self.expectedDurationSec = expectedDurationSec
        }
    }
}
