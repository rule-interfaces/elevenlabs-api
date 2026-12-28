public import ElevenLabs_Types_1
public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ChapterContentBlockResponseModel: Hashable, Sendable, JSON.Coded {
        public var blockId: String
        public var nodes: [ElevenLabs.ChapterContentBlockResponseModel.Nodes]

        public init(blockId: String, nodes: [ElevenLabs.ChapterContentBlockResponseModel.Nodes]) {
            self.blockId = blockId
            self.nodes = nodes
        }
    }
}

extension ElevenLabs.ChapterContentBlockResponseModel.Nodes {
    public static var coder: ElevenLabs.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["type"] == .string("tts_node") {
                    return .chapterContentBlockTtsNodeResponseModel(try ElevenLabs.ChapterContentBlockTtsNodeResponseModel.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("_other") {
                    return .chapterContentBlockExtendableNodeResponseModel(try ElevenLabs.ChapterContentBlockExtendableNodeResponseModel.coder.parse(json: json))
                }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .chapterContentBlockTtsNodeResponseModel(let value): try ElevenLabs.ChapterContentBlockTtsNodeResponseModel.coder.json(value)
                case .chapterContentBlockExtendableNodeResponseModel(let value): try ElevenLabs.ChapterContentBlockExtendableNodeResponseModel.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension ElevenLabs.ChapterContentBlockResponseModel {
    public enum Nodes: Hashable, Sendable, JSON.Coded {
        indirect case chapterContentBlockTtsNodeResponseModel(ElevenLabs.ChapterContentBlockTtsNodeResponseModel)
        indirect case chapterContentBlockExtendableNodeResponseModel(ElevenLabs.ChapterContentBlockExtendableNodeResponseModel)
        case other(JSON)
    }
}
