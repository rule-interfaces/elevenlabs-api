public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AudioNativeEditContentResponseModel: Hashable, Sendable, JSON.Coded {
        public var projectId: String
        public var converting: Bool
        public var publishing: Bool
        public var htmlSnippet: String

        public init(projectId: String, converting: Bool, publishing: Bool, htmlSnippet: String) {
            self.projectId = projectId
            self.converting = converting
            self.publishing = publishing
            self.htmlSnippet = htmlSnippet
        }
    }
}

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AudioNativeCreateProjectResponseModel: Hashable, Sendable, JSON.Coded {
        public var projectId: String
        public var converting: Bool
        public var htmlSnippet: String

        public init(projectId: String, converting: Bool, htmlSnippet: String) {
            self.projectId = projectId
            self.converting = converting
            self.htmlSnippet = htmlSnippet
        }
    }
}
