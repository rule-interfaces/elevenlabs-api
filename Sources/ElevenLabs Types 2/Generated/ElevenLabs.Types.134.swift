import Coder_Macros
public import ElevenLabs_Types_1
public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TextOutputItem: Hashable, Sendable, JSON.Coded {
        @Absent(ElevenLabs.TextOutputItem.TypeValue.text)
        public let type: ElevenLabs.TextOutputItem.TypeValue
        public let role: ElevenLabs.TextOutputItem.Role
        public var text: String
        public var id: String?
        public var createdAtUnixMs: Int64?

        public init(text: String, id: String? = nil, createdAtUnixMs: Int64? = nil) {
            self.text = text
            self.id = id
            self.createdAtUnixMs = createdAtUnixMs
            self.type = .text
            self.role = .agent
        }

        private init(type: ElevenLabs.TextOutputItem.TypeValue, role: ElevenLabs.TextOutputItem.Role, text: String, id: String?, createdAtUnixMs: Int64?) {
            self.type = type
            self.role = role
            self.text = text
            self.id = id
            self.createdAtUnixMs = createdAtUnixMs
        }
    }
}

extension ElevenLabs.TextOutputItem.TypeValue {
    public var description: String { rawValue }
}

extension ElevenLabs.TextOutputItem.Role {
    public var description: String { rawValue }
}

extension ElevenLabs.TextOutputItem {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case text
    }
}

extension ElevenLabs.TextOutputItem {
    public enum Role: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case agent
    }
}
