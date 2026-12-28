public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FieldConflict: Hashable, Sendable, JSON.Coded {
        public var path: String
        public var section: ElevenLabs.FieldConflict.Section
        public var id: String
        public var acceptsCustomValue: Bool
        public var baseValue: JSON?
        public var sourceValue: JSON?
        public var targetValue: JSON?

        public init(path: String, section: ElevenLabs.FieldConflict.Section, id: String, acceptsCustomValue: Bool, baseValue: JSON? = nil, sourceValue: JSON? = nil, targetValue: JSON? = nil) {
            self.path = path
            self.section = section
            self.id = id
            self.acceptsCustomValue = acceptsCustomValue
            self.baseValue = baseValue
            self.sourceValue = sourceValue
            self.targetValue = targetValue
        }
    }
}

extension ElevenLabs.FieldConflict.Section {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "conversation_config": .conversationConfig
            case "platform_settings": .platformSettings
            case "procedures": .procedures
            case "workflow": .workflow
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .conversationConfig: "conversation_config"
        case .platformSettings: "platform_settings"
        case .procedures: "procedures"
        case .workflow: "workflow"
        case .other(let value): value
        }
    }
}

extension ElevenLabs.FieldConflict {
    public enum Section: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case conversationConfig
        case platformSettings
        case procedures
        case workflow
        case other(String)
    }
}
