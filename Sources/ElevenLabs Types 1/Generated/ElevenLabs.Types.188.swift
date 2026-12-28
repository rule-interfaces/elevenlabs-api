public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LanguagePresetTranslation: Hashable, Sendable, JSON.Coded {
        public var sourceHash: String
        public var text: String

        public init(sourceHash: String, text: String) {
            self.sourceHash = sourceHash
            self.text = text
        }
    }
}

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DynamicVariablesConfigInput: Hashable, Sendable, JSON.Coded {
        public var dynamicVariablePlaceholders: JSON?

        public init(dynamicVariablePlaceholders: JSON? = nil) {
            self.dynamicVariablePlaceholders = dynamicVariablePlaceholders
        }
    }
}
