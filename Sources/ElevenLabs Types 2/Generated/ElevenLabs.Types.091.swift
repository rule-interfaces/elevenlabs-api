public import ElevenLabs_Types_1
public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ChapterContentBlockInputModel: Hashable, Sendable, JSON.Coded {
        public var nodes: [ElevenLabs.ChapterContentParagraphTtsNodeInputModel]
        public var subType: ElevenLabs.ChapterContentBlockInputModel.SubType?
        public var blockId: String?

        public init(nodes: [ElevenLabs.ChapterContentParagraphTtsNodeInputModel], subType: ElevenLabs.ChapterContentBlockInputModel.SubType? = nil, blockId: String? = nil) {
            self.nodes = nodes
            self.subType = subType
            self.blockId = blockId
        }
    }
}

extension ElevenLabs.ChapterContentBlockInputModel.SubType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "p": .p
            case "h1": .h1
            case "h2": .h2
            case "h3": .h3
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .p: "p"
        case .h1: "h1"
        case .h2: "h2"
        case .h3: "h3"
        case .other(let value): value
        }
    }
}

extension ElevenLabs.ChapterContentBlockInputModel {
    public enum SubType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case p
        case h1
        case h2
        case h3
        case other(String)
    }
}
