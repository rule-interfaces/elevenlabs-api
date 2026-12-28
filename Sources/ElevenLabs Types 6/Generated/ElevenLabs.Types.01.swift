public import ElevenLabs_Types_1
public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetVoicesResponseModel: Hashable, Sendable, JSON.Coded {
        public var voices: [ElevenLabs.VoiceResponseModel]

        public init(voices: [ElevenLabs.VoiceResponseModel]) {
            self.voices = voices
        }
    }
}
