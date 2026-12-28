public import ElevenLabs_Types_1
public import ElevenLabs_Types_2
public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TemplatePort: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var contentSchema: ElevenLabs.ContentSchema

        public init(id: String, contentSchema: ElevenLabs.ContentSchema) {
            self.id = id
            self.contentSchema = contentSchema
        }
    }
}
