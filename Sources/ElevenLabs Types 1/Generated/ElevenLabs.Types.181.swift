import Coder_Macros
public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MusicExploreSongSourceContext: Hashable, Sendable, JSON.Coded {
        @Absent(ElevenLabs.MusicExploreSongSourceContext.SourceType.musicExploreSong)
        public let sourceType: ElevenLabs.MusicExploreSongSourceContext.SourceType
        public var musicExploreSongId: String
        public var title: String?
        public var description: String?
        public var bpm: Int64?
        public var vocals: String?
        public var lyrics: String?

        public init(musicExploreSongId: String, title: String? = nil, description: String? = nil, bpm: Int64? = nil, vocals: String? = nil, lyrics: String? = nil) {
            self.musicExploreSongId = musicExploreSongId
            self.title = title
            self.description = description
            self.bpm = bpm
            self.vocals = vocals
            self.lyrics = lyrics
            self.sourceType = .musicExploreSong
        }

        private init(sourceType: ElevenLabs.MusicExploreSongSourceContext.SourceType, musicExploreSongId: String, title: String?, description: String?, bpm: Int64?, vocals: String?, lyrics: String?) {
            self.sourceType = sourceType
            self.musicExploreSongId = musicExploreSongId
            self.title = title
            self.description = description
            self.bpm = bpm
            self.vocals = vocals
            self.lyrics = lyrics
        }
    }
}

extension ElevenLabs.MusicExploreSongSourceContext.SourceType {
    public var description: String { rawValue }
}

extension ElevenLabs.MusicExploreSongSourceContext {
    public enum SourceType: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case musicExploreSong = "music_explore_song"
    }
}
