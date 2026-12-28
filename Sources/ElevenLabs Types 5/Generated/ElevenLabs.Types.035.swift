public import ElevenLabs_Types_1
public import ElevenLabs_Types_2
public import ElevenLabs_Types_3
public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UserMessageInputItem: Hashable, Sendable, JSON.Coded {
        public let type: ElevenLabs.UserMessageInputItem.TypeValue
        public var content: [ElevenLabs.UserMessageInputItem.Content]

        public init(content: [ElevenLabs.UserMessageInputItem.Content]) {
            self.content = content
            self.type = .userMessage
        }

        private init(type: ElevenLabs.UserMessageInputItem.TypeValue, content: [ElevenLabs.UserMessageInputItem.Content]) {
            self.type = type
            self.content = content
        }
    }
}

extension ElevenLabs.UserMessageInputItem.TypeValue {
    public var description: String { rawValue }
}

extension ElevenLabs.UserMessageInputItem.Content {
    public static var coder: ElevenLabs.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["type"] == .string("text") { return .textContentPart(try ElevenLabs.TextContentPart.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("file") { return .fileContentPart(try ElevenLabs.FileContentPart.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .textContentPart(let value): try ElevenLabs.TextContentPart.coder.json(value)
                case .fileContentPart(let value): try ElevenLabs.FileContentPart.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension ElevenLabs.UserMessageInputItem {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case userMessage = "user_message"
    }
}

extension ElevenLabs.UserMessageInputItem {
    public enum Content: Hashable, Sendable, JSON.Coded {
        indirect case textContentPart(ElevenLabs.TextContentPart)
        indirect case fileContentPart(ElevenLabs.FileContentPart)
        case other(JSON)
    }
}
