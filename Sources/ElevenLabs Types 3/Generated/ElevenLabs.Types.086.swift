public import ElevenLabs_Types_1
public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FileContentPart: Hashable, Sendable, JSON.Coded {
        public let type: ElevenLabs.FileContentPart.TypeValue
        public var source: ElevenLabs.FileContentPart.Source

        public init(source: ElevenLabs.FileContentPart.Source) {
            self.source = source
            self.type = .file
        }

        private init(type: ElevenLabs.FileContentPart.TypeValue, source: ElevenLabs.FileContentPart.Source) {
            self.type = type
            self.source = source
        }
    }
}

extension ElevenLabs.FileContentPart.TypeValue {
    public var description: String { rawValue }
}

extension ElevenLabs.FileContentPart.Source {
    public static var coder: ElevenLabs.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["type"] == .string("base64") { return .base64FileSource(try ElevenLabs.Base64FileSource.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("file_id") { return .fileIdSource(try ElevenLabs.FileIdSource.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .base64FileSource(let value): try ElevenLabs.Base64FileSource.coder.json(value)
                case .fileIdSource(let value): try ElevenLabs.FileIdSource.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension ElevenLabs.FileContentPart {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case file
    }
}

extension ElevenLabs.FileContentPart {
    public enum Source: Hashable, Sendable, JSON.Coded {
        indirect case base64FileSource(ElevenLabs.Base64FileSource)
        indirect case fileIdSource(ElevenLabs.FileIdSource)
        case other(JSON)
    }
}
