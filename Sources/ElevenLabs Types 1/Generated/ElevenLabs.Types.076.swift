public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AudioEffectsFilterPresetResponseModel: Hashable, Sendable, JSON.Coded {
        public var filterPresetId: String
        public var name: String
        public var description: String?

        public init(filterPresetId: String, name: String, description: String? = nil) {
            self.filterPresetId = filterPresetId
            self.name = name
            self.description = description
        }
    }
}

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AudioEffectsEnvironmentResponseModel: Hashable, Sendable, JSON.Coded {
        public var environmentId: String
        public var name: String
        public var description: String?

        public init(environmentId: String, name: String, description: String? = nil) {
            self.environmentId = environmentId
            self.name = name
            self.description = description
        }
    }
}
