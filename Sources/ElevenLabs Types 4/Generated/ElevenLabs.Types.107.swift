public import ElevenLabs_Types_1
public import ElevenLabs_Types_2
public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct VerificationAttemptResponseModel: Hashable, Sendable, JSON.Coded {
        public var text: String
        public var dateUnix: Int64
        public var accepted: Bool
        public var similarity: Double
        public var levenshteinDistance: Double
        public var recording: ElevenLabs.RecordingResponseModel?

        public init(text: String, dateUnix: Int64, accepted: Bool, similarity: Double, levenshteinDistance: Double, recording: ElevenLabs.RecordingResponseModel? = nil) {
            self.text = text
            self.dateUnix = dateUnix
            self.accepted = accepted
            self.similarity = similarity
            self.levenshteinDistance = levenshteinDistance
            self.recording = recording
        }
    }
}
