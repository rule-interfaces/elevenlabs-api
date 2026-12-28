public import ElevenLabs_Types_1
public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ReceptionIntakeQuestion: Hashable, Sendable, JSON.Coded {
        public var label: String
        public var id: String?
        public var kind: ElevenLabs.ReceptionIntakeQuestion.Kind?
        public var options: [String]?
        public var required: Bool?
        public var isActive: Bool?

        public init(label: String, id: String? = nil, kind: ElevenLabs.ReceptionIntakeQuestion.Kind? = nil, options: [String]? = nil, required: Bool? = nil, isActive: Bool? = nil) {
            self.label = label
            self.id = id
            self.kind = kind
            self.options = options
            self.required = required
            self.isActive = isActive
        }
    }
}

extension ElevenLabs.ReceptionIntakeQuestion.Kind {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "text": .text
            case "number": .number
            case "choice": .choice
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .text: "text"
        case .number: "number"
        case .choice: "choice"
        case .other(let value): value
        }
    }
}

extension ElevenLabs.ReceptionIntakeQuestion {
    public enum Kind: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case text
        case number
        case choice
        case other(String)
    }
}
