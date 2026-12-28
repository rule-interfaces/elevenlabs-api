public import ElevenLabs_Types_1
public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ProjectMutedTracksResponseModel: Hashable, Sendable, JSON.Coded {
        public var chapterIds: [String]

        public init(chapterIds: [String]) {
            self.chapterIds = chapterIds
        }
    }
}

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PronunciationDictionaryVersionLocatorDBModel: Hashable, Sendable, JSON.Coded {
        public var pronunciationDictionaryId: String
        public var versionId: String?

        public init(pronunciationDictionaryId: String, versionId: String? = nil) {
            self.pronunciationDictionaryId = pronunciationDictionaryId
            self.versionId = versionId
        }
    }
}

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct VoiceSettings: Hashable, Sendable, JSON.Coded {
        public var cloningStrength: Int64?

        public init(cloningStrength: Int64? = nil) {
            self.cloningStrength = cloningStrength
        }
    }
}
