public import ElevenLabs_Types_1
public import ElevenLabs_Types_3
public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DataCollectionResultCommonModel: Hashable, Sendable, JSON.Coded {
        public var dataCollectionId: String
        public var rationale: String
        public var name: String?
        public var value: JSON?
        public var jsonSchema: ElevenLabs.DataCollectionJsonSchemaProperty?

        public init(dataCollectionId: String, rationale: String, name: String? = nil, value: JSON? = nil, jsonSchema: ElevenLabs.DataCollectionJsonSchemaProperty? = nil) {
            self.dataCollectionId = dataCollectionId
            self.rationale = rationale
            self.name = name
            self.value = value
            self.jsonSchema = jsonSchema
        }
    }
}
