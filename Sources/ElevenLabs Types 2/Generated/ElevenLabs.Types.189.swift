public import ElevenLabs_Types_1
public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SampleConfigDBModel: Hashable, Sendable, JSON.Coded {
        public var isSample: Bool?
        public var parentId: String?
        public var parentType: ElevenLabs.SampleConfigDBModel.ParentType?
        public var chapterIds: [String]?

        public init(isSample: Bool? = nil, parentId: String? = nil, parentType: ElevenLabs.SampleConfigDBModel.ParentType? = nil, chapterIds: [String]? = nil) {
            self.isSample = isSample
            self.parentId = parentId
            self.parentType = parentType
            self.chapterIds = chapterIds
        }
    }
}

extension ElevenLabs.SampleConfigDBModel.ParentType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "read": .read
            case "collection": .collection
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .read: "read"
        case .collection: "collection"
        case .other(let value): value
        }
    }
}

extension ElevenLabs.SampleConfigDBModel {
    public enum ParentType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case read
        case collection
        case other(String)
    }
}
