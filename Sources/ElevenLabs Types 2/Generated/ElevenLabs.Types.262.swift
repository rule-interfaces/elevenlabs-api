public import ElevenLabs_Types_1
public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct WidgetTextContentsTranslation: Hashable, Sendable, JSON.Coded {
        public var source: [String: String]?
        public var text: [String: String]?

        public init(source: [String: String]? = nil, text: [String: String]? = nil) {
            self.source = source
            self.text = text
        }
    }
}
