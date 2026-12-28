public import ElevenLabs_Types_1
public import ElevenLabs_Types_2
public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PlatformLimits: Hashable, Sendable, JSON.Coded {
        public var credits: ElevenLabs.StoredUsagePlatformLimit?
        public var pvc: ElevenLabs.ComputedUsagePlatformLimit?
        public var concurrency: ElevenLabs.ComputedUsagePlatformLimit?
        public var dubbingConcurrency: ElevenLabs.ComputedUsagePlatformLimit?
        public var musicConcurrency: ElevenLabs.ComputedUsagePlatformLimit?

        public init(
            credits: ElevenLabs.StoredUsagePlatformLimit? = nil,
            pvc: ElevenLabs.ComputedUsagePlatformLimit? = nil,
            concurrency: ElevenLabs.ComputedUsagePlatformLimit? = nil,
            dubbingConcurrency: ElevenLabs.ComputedUsagePlatformLimit? = nil,
            musicConcurrency: ElevenLabs.ComputedUsagePlatformLimit? = nil
        ) {
            self.credits = credits
            self.pvc = pvc
            self.concurrency = concurrency
            self.dubbingConcurrency = dubbingConcurrency
            self.musicConcurrency = musicConcurrency
        }
    }
}
