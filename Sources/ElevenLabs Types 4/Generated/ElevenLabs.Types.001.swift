public import ElevenLabs_Types_1
public import ElevenLabs_Types_2
public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct VoicePreviewsResponseModel: Hashable, Sendable, JSON.Coded {
        public var previews: [ElevenLabs.VoicePreviewResponseModel]
        public var text: String

        public init(previews: [ElevenLabs.VoicePreviewResponseModel], text: String) {
            self.previews = previews
            self.text = text
        }
    }
}
