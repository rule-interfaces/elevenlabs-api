public import ElevenLabs_Types_1
public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MusicPrompt: Hashable, Sendable, JSON.Coded {
        public var positiveGlobalStyles: [String]
        public var negativeGlobalStyles: [String]
        public var sections: [ElevenLabs.SongSection]

        public init(positiveGlobalStyles: [String], negativeGlobalStyles: [String], sections: [ElevenLabs.SongSection]) {
            self.positiveGlobalStyles = positiveGlobalStyles
            self.negativeGlobalStyles = negativeGlobalStyles
            self.sections = sections
        }
    }
}
