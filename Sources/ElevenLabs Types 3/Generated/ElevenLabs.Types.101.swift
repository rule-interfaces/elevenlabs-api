public import ElevenLabs_Types_1
public import ElevenLabs_Types_2
public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SpeechEngineSummaryResponse: Hashable, Sendable, JSON.Coded {
        public var speechEngineId: String
        public var name: String
        public var voiceId: String
        public var createdAtUnixSecs: Int64
        public var updatedAtUnixSecs: Int64
        public var tags: [String]
        public var accessInfo: ElevenLabs.ResourceAccessInfo

        public init(speechEngineId: String, name: String, voiceId: String, createdAtUnixSecs: Int64, updatedAtUnixSecs: Int64, tags: [String], accessInfo: ElevenLabs.ResourceAccessInfo) {
            self.speechEngineId = speechEngineId
            self.name = name
            self.voiceId = voiceId
            self.createdAtUnixSecs = createdAtUnixSecs
            self.updatedAtUnixSecs = updatedAtUnixSecs
            self.tags = tags
            self.accessInfo = accessInfo
        }
    }
}
