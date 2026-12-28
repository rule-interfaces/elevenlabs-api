public import ElevenLabs_Types_1
public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ForcedAlignmentResponseModel: Hashable, Sendable, JSON.Coded {
        public var characters: [ElevenLabs.ForcedAlignmentCharacterResponseModel]
        public var words: [ElevenLabs.ForcedAlignmentWordResponseModel]
        public var loss: Double

        public init(characters: [ElevenLabs.ForcedAlignmentCharacterResponseModel], words: [ElevenLabs.ForcedAlignmentWordResponseModel], loss: Double) {
            self.characters = characters
            self.words = words
            self.loss = loss
        }
    }
}
