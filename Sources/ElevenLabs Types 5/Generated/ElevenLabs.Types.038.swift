public import ElevenLabs_Types_1
public import ElevenLabs_Types_3
public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RAGIndexBatchSuccessfulResponseModel: Hashable, Sendable, JSON.Coded {
        public let status: ElevenLabs.RAGIndexBatchSuccessfulResponseModel.Status
        public var data: ElevenLabs.RAGDocumentIndexResponseModel

        public init(data: ElevenLabs.RAGDocumentIndexResponseModel) {
            self.data = data
            self.status = .success
        }

        private init(status: ElevenLabs.RAGIndexBatchSuccessfulResponseModel.Status, data: ElevenLabs.RAGDocumentIndexResponseModel) {
            self.status = status
            self.data = data
        }
    }
}

extension ElevenLabs.RAGIndexBatchSuccessfulResponseModel.Status {
    public var description: String { rawValue }
}

extension ElevenLabs.RAGIndexBatchSuccessfulResponseModel {
    public enum Status: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case success
    }
}
