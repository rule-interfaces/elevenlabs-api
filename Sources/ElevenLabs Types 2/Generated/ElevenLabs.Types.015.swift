public import ElevenLabs_Types_1
public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SegmentTranslationResponse: Hashable, Sendable, JSON.Coded {
        public var version: Int64

        public init(version: Int64) {
            self.version = version
        }
    }
}

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SegmentDubResponse: Hashable, Sendable, JSON.Coded {
        public var version: Int64

        public init(version: Int64) {
            self.version = version
        }
    }
}

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UsageCharactersResponseModel: Hashable, Sendable, JSON.Coded {
        public var time: [Int64]
        public var usage: [String: [Double]]

        public init(time: [Int64], usage: [String: [Double]]) {
            self.time = time
            self.usage = usage
        }
    }
}
