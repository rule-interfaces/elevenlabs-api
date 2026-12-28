public import ElevenLabs_Types_1
public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AnyOfJsonSchemaPropertyInput: Hashable, Sendable, JSON.Coded {
        public var anyOf: [ElevenLabs.ObjectJsonSchemaPropertyInput]
        public var discriminator: String
        public var description: String?

        public init(anyOf: [ElevenLabs.ObjectJsonSchemaPropertyInput], discriminator: String, description: String? = nil) {
            self.anyOf = anyOf
            self.discriminator = discriminator
            self.description = description
        }
    }
}
