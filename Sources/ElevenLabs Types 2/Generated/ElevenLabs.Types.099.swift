public import ElevenLabs_Types_1
public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SimilarVoice: Hashable, Sendable, JSON.Coded {
        public var voiceId: String
        public var name: String
        public var category: ElevenLabs.SimilarVoice.Category
        public var description: String?
        public var previewUrl: String?

        public init(voiceId: String, name: String, category: ElevenLabs.SimilarVoice.Category, description: String? = nil, previewUrl: String? = nil) {
            self.voiceId = voiceId
            self.name = name
            self.category = category
            self.description = description
            self.previewUrl = previewUrl
        }
    }
}

extension ElevenLabs.SimilarVoice.Category {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "premade": .premade
            case "cloned": .cloned
            case "generated": .generated
            case "professional": .professional
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .premade: "premade"
        case .cloned: "cloned"
        case .generated: "generated"
        case .professional: "professional"
        case .other(let value): value
        }
    }
}

extension ElevenLabs.SimilarVoice {
    public enum Category: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case premade
        case cloned
        case generated
        case professional
        case other(String)
    }
}
