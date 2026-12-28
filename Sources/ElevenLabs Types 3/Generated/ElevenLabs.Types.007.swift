public import ElevenLabs_Types_1
public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetAudioNativeProjectSettingsResponseModel: Hashable, Sendable, JSON.Coded {
        public var enabled: Bool
        public var snapshotId: String?
        public var settings: ElevenLabs.AudioNativeProjectSettingsResponseModel?

        public init(enabled: Bool, snapshotId: String? = nil, settings: ElevenLabs.AudioNativeProjectSettingsResponseModel? = nil) {
            self.enabled = enabled
            self.snapshotId = snapshotId
            self.settings = settings
        }
    }
}

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DubbingTargetSegmentUpdateResponse: Hashable, Sendable, JSON.Coded {
        public var segment: ElevenLabs.DubbingTargetTranscriptSegment
        public var revision: Int64

        public init(segment: ElevenLabs.DubbingTargetTranscriptSegment, revision: Int64) {
            self.segment = segment
            self.revision = revision
        }
    }
}
