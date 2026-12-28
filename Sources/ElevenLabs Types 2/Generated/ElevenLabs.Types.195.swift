public import ElevenLabs_Types_1
public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct WhatsAppTemplateImageParamDetails: Hashable, Sendable, JSON.Coded {
        public var link: String

        public init(link: String) {
            self.link = link
        }
    }
}

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct WhatsAppTemplateDocumentParamDetails: Hashable, Sendable, JSON.Coded {
        public var link: String
        public var filename: String?

        public init(link: String, filename: String? = nil) {
            self.link = link
            self.filename = filename
        }
    }
}
