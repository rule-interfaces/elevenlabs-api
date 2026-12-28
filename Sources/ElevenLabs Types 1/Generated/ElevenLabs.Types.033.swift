public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CreateProcedureResponseModel: Hashable, Sendable, JSON.Coded {
        public var procedureId: String

        public init(procedureId: String) {
            self.procedureId = procedureId
        }
    }
}

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CreateAgentBranchResponseModel: Hashable, Sendable, JSON.Coded {
        public var createdBranchId: String
        public var createdVersionId: String

        public init(createdBranchId: String, createdVersionId: String) {
            self.createdBranchId = createdBranchId
            self.createdVersionId = createdVersionId
        }
    }
}
