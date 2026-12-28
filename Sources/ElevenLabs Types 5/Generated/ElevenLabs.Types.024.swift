public import ElevenLabs_Types_1
public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MultichannelSpeechToTextResponseModel: Hashable, Sendable, JSON.Coded {
        public var transcripts: [ElevenLabs.SpeechToTextChunkResponseModel]
        public var transcriptionId: String?
        public var audioDurationSecs: Double?

        public init(transcripts: [ElevenLabs.SpeechToTextChunkResponseModel], transcriptionId: String? = nil, audioDurationSecs: Double? = nil) {
            self.transcripts = transcripts
            self.transcriptionId = transcriptionId
            self.audioDurationSecs = audioDurationSecs
        }
    }
}
