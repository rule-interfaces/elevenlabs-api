import Coder_Macros
public import ElevenLabs_Types_1
public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct StartProcedureToolResultSuccessModel: Hashable, Sendable, JSON.Coded {
        @Absent(ElevenLabs.StartProcedureToolResultSuccessModel.ResultType.startProcedureSuccess)
        public let resultType: ElevenLabs.StartProcedureToolResultSuccessModel.ResultType
        @Absent(ElevenLabs.StartProcedureToolResultSuccessModel.Status.success)
        public let status: ElevenLabs.StartProcedureToolResultSuccessModel.Status
        public var procedureId: String
        public var procedureName: String
        public var procedureEntryWorkflowNode: String?
        public var procedureReturnWorkflowNode: String?
        public var message: String?

        public init(procedureId: String, procedureName: String, procedureEntryWorkflowNode: String? = nil, procedureReturnWorkflowNode: String? = nil, message: String? = nil) {
            self.procedureId = procedureId
            self.procedureName = procedureName
            self.procedureEntryWorkflowNode = procedureEntryWorkflowNode
            self.procedureReturnWorkflowNode = procedureReturnWorkflowNode
            self.message = message
            self.resultType = .startProcedureSuccess
            self.status = .success
        }

        private init(
            resultType: ElevenLabs.StartProcedureToolResultSuccessModel.ResultType,
            status: ElevenLabs.StartProcedureToolResultSuccessModel.Status,
            procedureId: String,
            procedureName: String,
            procedureEntryWorkflowNode: String?,
            procedureReturnWorkflowNode: String?,
            message: String?
        ) {
            self.resultType = resultType
            self.status = status
            self.procedureId = procedureId
            self.procedureName = procedureName
            self.procedureEntryWorkflowNode = procedureEntryWorkflowNode
            self.procedureReturnWorkflowNode = procedureReturnWorkflowNode
            self.message = message
        }
    }
}

extension ElevenLabs.StartProcedureToolResultSuccessModel.ResultType {
    public var description: String { rawValue }
}

extension ElevenLabs.StartProcedureToolResultSuccessModel.Status {
    public var description: String { rawValue }
}

extension ElevenLabs.StartProcedureToolResultSuccessModel {
    public enum ResultType: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case startProcedureSuccess = "start_procedure_success"
    }
}

extension ElevenLabs.StartProcedureToolResultSuccessModel {
    public enum Status: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case success
    }
}
