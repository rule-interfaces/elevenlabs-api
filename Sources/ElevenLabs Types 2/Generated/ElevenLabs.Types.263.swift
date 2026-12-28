public import ElevenLabs_Types_1
public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct WidgetTermsTranslation: Hashable, Sendable, JSON.Coded {
        public var sourceHash: String
        public var text: String

        public init(sourceHash: String, text: String) {
            self.sourceHash = sourceHash
            self.text = text
        }
    }
}
