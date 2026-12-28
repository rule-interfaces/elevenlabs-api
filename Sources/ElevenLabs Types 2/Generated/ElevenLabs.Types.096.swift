public import ElevenLabs_Types_1
public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PronunciationDictionaryLocatorResponseModel: Hashable, Sendable, JSON.Coded {
        public var pronunciationDictionaryId: String
        public var versionId: String?

        public init(pronunciationDictionaryId: String, versionId: String? = nil) {
            self.pronunciationDictionaryId = pronunciationDictionaryId
            self.versionId = versionId
        }
    }
}
