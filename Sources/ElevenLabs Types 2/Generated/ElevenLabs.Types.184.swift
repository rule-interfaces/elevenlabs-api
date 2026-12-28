import Coder_Macros
public import ElevenLabs_Types_1
public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SongSourceContext: Hashable, Sendable, JSON.Coded {
        @Absent(ElevenLabs.SongSourceContext.SourceType.song)
        public let sourceType: ElevenLabs.SongSourceContext.SourceType
        public var songId: String
        public var chatId: String?
        public var title: String?
        public var description: String?
        public var genres: [String]?
        public var languages: [String]?
        public var isExplicit: Bool?
        public var bpm: Int64?
        public var generationSettings: JSON?

        public init(
            songId: String,
            chatId: String? = nil,
            title: String? = nil,
            description: String? = nil,
            genres: [String]? = nil,
            languages: [String]? = nil,
            isExplicit: Bool? = nil,
            bpm: Int64? = nil,
            generationSettings: JSON? = nil
        ) {
            self.songId = songId
            self.chatId = chatId
            self.title = title
            self.description = description
            self.genres = genres
            self.languages = languages
            self.isExplicit = isExplicit
            self.bpm = bpm
            self.generationSettings = generationSettings
            self.sourceType = .song
        }

        private init(
            sourceType: ElevenLabs.SongSourceContext.SourceType,
            songId: String,
            chatId: String?,
            title: String?,
            description: String?,
            genres: [String]?,
            languages: [String]?,
            isExplicit: Bool?,
            bpm: Int64?,
            generationSettings: JSON?
        ) {
            self.sourceType = sourceType
            self.songId = songId
            self.chatId = chatId
            self.title = title
            self.description = description
            self.genres = genres
            self.languages = languages
            self.isExplicit = isExplicit
            self.bpm = bpm
            self.generationSettings = generationSettings
        }
    }
}

extension ElevenLabs.SongSourceContext.SourceType {
    public var description: String { rawValue }
}

extension ElevenLabs.SongSourceContext {
    public enum SourceType: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case song
    }
}
