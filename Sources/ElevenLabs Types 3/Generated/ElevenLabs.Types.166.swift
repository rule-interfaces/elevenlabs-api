public import ElevenLabs_Types_1
public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PlatformUsage: Hashable, Sendable, JSON.Coded {
        public var categoryUsage: [String: ElevenLabs.PlatformCategoryUsage]?

        public init(categoryUsage: [String: ElevenLabs.PlatformCategoryUsage]? = nil) {
            self.categoryUsage = categoryUsage
        }
    }
}
