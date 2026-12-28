public import ElevenLabs_Types_1
public import ElevenLabs_Types_4
public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DubbingTranscriptResponseModel: Hashable, Sendable, JSON.Coded {
        public var language: String
        public var utterances: [ElevenLabs.DubbingTranscriptUtterance]

        public init(language: String, utterances: [ElevenLabs.DubbingTranscriptUtterance]) {
            self.language = language
            self.utterances = utterances
        }
    }
}
