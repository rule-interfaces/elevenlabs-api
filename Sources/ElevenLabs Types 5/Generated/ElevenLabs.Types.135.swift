public import ElevenLabs_Types_1
public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TemplateVersion: Hashable, Sendable, JSON.Coded {
        public var versionId: String
        public var publishedAtUnix: Int64
        public var isLatest: Bool
        public var inputs: [ElevenLabs.TemplatePort]
        public var outputs: [ElevenLabs.TemplatePort]

        public init(versionId: String, publishedAtUnix: Int64, isLatest: Bool, inputs: [ElevenLabs.TemplatePort], outputs: [ElevenLabs.TemplatePort]) {
            self.versionId = versionId
            self.publishedAtUnix = publishedAtUnix
            self.isLatest = isLatest
            self.inputs = inputs
            self.outputs = outputs
        }
    }
}
