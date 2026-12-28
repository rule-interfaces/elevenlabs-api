public import ElevenLabs_Types_1
public import ElevenLabs_Types_5
public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TemplateSummary: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var name: String
        public var versions: [ElevenLabs.TemplateVersion]
        public var hasMoreVersions: Bool
        public var description: String?

        public init(id: String, name: String, versions: [ElevenLabs.TemplateVersion], hasMoreVersions: Bool, description: String? = nil) {
            self.id = id
            self.name = name
            self.versions = versions
            self.hasMoreVersions = hasMoreVersions
            self.description = description
        }
    }
}
