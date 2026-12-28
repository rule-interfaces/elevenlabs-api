public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CharacterAlignmentResponseModel: Hashable, Sendable, JSON.Coded {
        public var characters: [String]
        public var characterStartTimesSeconds: [Double]
        public var characterEndTimesSeconds: [Double]

        public init(characters: [String], characterStartTimesSeconds: [Double], characterEndTimesSeconds: [Double]) {
            self.characters = characters
            self.characterStartTimesSeconds = characterStartTimesSeconds
            self.characterEndTimesSeconds = characterEndTimesSeconds
        }
    }
}
