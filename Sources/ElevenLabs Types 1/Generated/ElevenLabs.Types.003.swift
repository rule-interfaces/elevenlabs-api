public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DeleteVoiceResponseModel: Hashable, Sendable, JSON.Coded {
        public var status: String

        public init(status: String) {
            self.status = status
        }
    }
}

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EditVoiceResponseModel: Hashable, Sendable, JSON.Coded {
        public var status: String

        public init(status: String) {
            self.status = status
        }
    }
}

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EffectsSpecInput: Hashable, Sendable, JSON.Coded {
        public var filterPresetId: String?
        public var distance: Double?
        public var environmentId: String?
        public var backgroundNoiseId: String?
        public var sendLevel: Double?
        public var pan: Double?

        public init(filterPresetId: String? = nil, distance: Double? = nil, environmentId: String? = nil, backgroundNoiseId: String? = nil, sendLevel: Double? = nil, pan: Double? = nil) {
            self.filterPresetId = filterPresetId
            self.distance = distance
            self.environmentId = environmentId
            self.backgroundNoiseId = backgroundNoiseId
            self.sendLevel = sendLevel
            self.pan = pan
        }
    }
}
