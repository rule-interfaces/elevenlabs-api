public import ElevenLabs_Types_1
public import ElevenLabs_Types_2
public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct StreamingAudioChunkWithTimestampsAndVoiceSegmentsResponseModel: Hashable, Sendable, JSON.Coded {
        public var audioBase64: String
        public var voiceSegments: [ElevenLabs.VoiceSegment]
        public var alignment: ElevenLabs.CharacterAlignmentResponseModel?
        public var normalizedAlignment: ElevenLabs.CharacterAlignmentResponseModel?

        public init(
            audioBase64: String,
            voiceSegments: [ElevenLabs.VoiceSegment],
            alignment: ElevenLabs.CharacterAlignmentResponseModel? = nil,
            normalizedAlignment: ElevenLabs.CharacterAlignmentResponseModel? = nil
        ) {
            self.audioBase64 = audioBase64
            self.voiceSegments = voiceSegments
            self.alignment = alignment
            self.normalizedAlignment = normalizedAlignment
        }
    }
}
