public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ContextualUpdateInputItem: Hashable, Sendable, JSON.Coded {
        public let type: ElevenLabs.ContextualUpdateInputItem.TypeValue
        public var text: String
        public var contextId: String
        public var placement: ElevenLabs.ContextualUpdateInputItem.Placement?

        public init(text: String, contextId: String, placement: ElevenLabs.ContextualUpdateInputItem.Placement? = nil) {
            self.text = text
            self.contextId = contextId
            self.placement = placement
            self.type = .contextualUpdate
        }

        private init(type: ElevenLabs.ContextualUpdateInputItem.TypeValue, text: String, contextId: String, placement: ElevenLabs.ContextualUpdateInputItem.Placement?) {
            self.type = type
            self.text = text
            self.contextId = contextId
            self.placement = placement
        }
    }
}

extension ElevenLabs.ContextualUpdateInputItem.TypeValue {
    public var description: String { rawValue }
}

extension ElevenLabs.ContextualUpdateInputItem.Placement {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "in_place": .inPlace
            case "end": .end
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .inPlace: "in_place"
        case .end: "end"
        case .other(let value): value
        }
    }
}

extension ElevenLabs.ContextualUpdateInputItem {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case contextualUpdate = "contextual_update"
    }
}

extension ElevenLabs.ContextualUpdateInputItem {
    public enum Placement: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case inPlace
        case end
        case other(String)
    }
}
