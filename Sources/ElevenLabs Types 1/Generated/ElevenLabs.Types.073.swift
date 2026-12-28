import Coder_Macros
public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DateModel: Hashable, Sendable, JSON.Coded {
        public var year: Int64
        public var month: Int64
        public var day: Int64

        public init(year: Int64, month: Int64, day: Int64) {
            self.year = year
            self.month = month
            self.day = day
        }
    }
}

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PlaceholderBlock: Hashable, Sendable, JSON.Coded {
        @Absent(ElevenLabs.PlaceholderBlock.TypeValue.placeholder)
        public let type: ElevenLabs.PlaceholderBlock.TypeValue
        public var key: String

        public init(key: String) {
            self.key = key
            self.type = .placeholder
        }

        private init(type: ElevenLabs.PlaceholderBlock.TypeValue, key: String) {
            self.type = type
            self.key = key
        }
    }
}

extension ElevenLabs.PlaceholderBlock.TypeValue {
    public var description: String { rawValue }
}

extension ElevenLabs.PlaceholderBlock {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case placeholder
    }
}
