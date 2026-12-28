public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct KnowledgeBaseDeletedResponseModel: Hashable, Sendable, JSON.Coded {
        public var id: String

        public init(id: String) {
            self.id = id
        }
    }
}

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DynamicVariablesConfig: Hashable, Sendable, JSON.Coded {
        public var dynamicVariablePlaceholders: JSON?

        public init(dynamicVariablePlaceholders: JSON? = nil) {
            self.dynamicVariablePlaceholders = dynamicVariablePlaceholders
        }
    }
}
