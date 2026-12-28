public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FileIdSource: Hashable, Sendable, JSON.Coded {
        public let type: ElevenLabs.FileIdSource.TypeValue
        public var fileId: String

        public init(fileId: String) {
            self.fileId = fileId
            self.type = .fileId
        }

        private init(type: ElevenLabs.FileIdSource.TypeValue, fileId: String) {
            self.type = type
            self.fileId = fileId
        }
    }
}

extension ElevenLabs.FileIdSource.TypeValue {
    public var description: String { rawValue }
}

extension ElevenLabs.FileIdSource {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case fileId = "file_id"
    }
}
