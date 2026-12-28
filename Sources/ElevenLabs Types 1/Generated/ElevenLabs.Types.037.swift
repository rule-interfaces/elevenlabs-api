public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CreateAgentTestFolderResponseModel: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var name: String

        public init(id: String, name: String) {
            self.id = id
            self.name = name
        }
    }
}

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ConvAIFileUploadResponseModel: Hashable, Sendable, JSON.Coded {
        public var fileId: String

        public init(fileId: String) {
            self.fileId = fileId
        }
    }
}
