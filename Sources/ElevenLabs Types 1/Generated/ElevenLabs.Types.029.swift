public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EditedTranscript: Hashable, Sendable, JSON.Coded {
        public let kind: ElevenLabs.EditedTranscript.Kind
        public var text: String
        public var editedText: String

        public init(text: String, editedText: String) {
            self.text = text
            self.editedText = editedText
            self.kind = .transcript
        }

        private init(kind: ElevenLabs.EditedTranscript.Kind, text: String, editedText: String) {
            self.kind = kind
            self.text = text
            self.editedText = editedText
        }
    }
}

extension ElevenLabs.EditedTranscript.Kind {
    public var description: String { rawValue }
}

extension ElevenLabs.EditedTranscript {
    public enum Kind: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case transcript
    }
}
