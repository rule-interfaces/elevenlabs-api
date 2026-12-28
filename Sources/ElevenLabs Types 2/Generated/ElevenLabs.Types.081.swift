public import ElevenLabs_Types_1
public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BookingDetailRow: Hashable, Sendable, JSON.Coded {
        public var label: [ElevenLabs.BookingDetailRow.Label]?
        public var value: [ElevenLabs.BookingDetailRow.Value]?

        public init(label: [ElevenLabs.BookingDetailRow.Label]? = nil, value: [ElevenLabs.BookingDetailRow.Value]? = nil) {
            self.label = label
            self.value = value
        }
    }
}

extension ElevenLabs.BookingDetailRow.Label {
    public static var coder: ElevenLabs.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["type"] == .string("text") { return .textBlock(try ElevenLabs.TextBlock.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("placeholder") { return .placeholderBlock(try ElevenLabs.PlaceholderBlock.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .textBlock(let value): try ElevenLabs.TextBlock.coder.json(value)
                case .placeholderBlock(let value): try ElevenLabs.PlaceholderBlock.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension ElevenLabs.BookingDetailRow.Value {
    public static var coder: ElevenLabs.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["type"] == .string("text") { return .textBlock(try ElevenLabs.TextBlock.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("placeholder") { return .placeholderBlock(try ElevenLabs.PlaceholderBlock.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .textBlock(let value): try ElevenLabs.TextBlock.coder.json(value)
                case .placeholderBlock(let value): try ElevenLabs.PlaceholderBlock.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension ElevenLabs.BookingDetailRow {
    public enum Label: Hashable, Sendable, JSON.Coded {
        indirect case textBlock(ElevenLabs.TextBlock)
        indirect case placeholderBlock(ElevenLabs.PlaceholderBlock)
        case other(JSON)
    }
}

extension ElevenLabs.BookingDetailRow {
    public enum Value: Hashable, Sendable, JSON.Coded {
        indirect case textBlock(ElevenLabs.TextBlock)
        indirect case placeholderBlock(ElevenLabs.PlaceholderBlock)
        case other(JSON)
    }
}
