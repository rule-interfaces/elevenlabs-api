public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CaptionStyleTemplateModel: Hashable, Sendable, JSON.Coded {
        public var key: String
        public var label: String
        public var requiresHighFps: Bool?

        public init(key: String, label: String, requiresHighFps: Bool? = nil) {
            self.key = key
            self.label = label
            self.requiresHighFps = requiresHighFps
        }
    }
}
