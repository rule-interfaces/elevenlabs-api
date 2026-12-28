import Coder_Macros
public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EndProcedureToolResultSuccessModel: Hashable, Sendable, JSON.Coded {
        @Absent(ElevenLabs.EndProcedureToolResultSuccessModel.ResultType.endProcedureSuccess)
        public let resultType: ElevenLabs.EndProcedureToolResultSuccessModel.ResultType
        @Absent(ElevenLabs.EndProcedureToolResultSuccessModel.Status.success)
        public let status: ElevenLabs.EndProcedureToolResultSuccessModel.Status
        public var procedureId: String
        public var procedureName: String
        public var completionBehavior: ElevenLabs.EndProcedureToolResultSuccessModel.CompletionBehavior?
        public var message: String?

        public init(procedureId: String, procedureName: String, completionBehavior: ElevenLabs.EndProcedureToolResultSuccessModel.CompletionBehavior? = nil, message: String? = nil) {
            self.procedureId = procedureId
            self.procedureName = procedureName
            self.completionBehavior = completionBehavior
            self.message = message
            self.resultType = .endProcedureSuccess
            self.status = .success
        }

        private init(
            resultType: ElevenLabs.EndProcedureToolResultSuccessModel.ResultType,
            status: ElevenLabs.EndProcedureToolResultSuccessModel.Status,
            procedureId: String,
            procedureName: String,
            completionBehavior: ElevenLabs.EndProcedureToolResultSuccessModel.CompletionBehavior?,
            message: String?
        ) {
            self.resultType = resultType
            self.status = status
            self.procedureId = procedureId
            self.procedureName = procedureName
            self.completionBehavior = completionBehavior
            self.message = message
        }
    }
}

extension ElevenLabs.EndProcedureToolResultSuccessModel.ResultType {
    public var description: String { rawValue }
}

extension ElevenLabs.EndProcedureToolResultSuccessModel.Status {
    public var description: String { rawValue }
}

extension ElevenLabs.EndProcedureToolResultSuccessModel.CompletionBehavior {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "continue": .`continue`
            case "end_turn": .endTurn
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .`continue`: "continue"
        case .endTurn: "end_turn"
        case .other(let value): value
        }
    }
}

extension ElevenLabs.EndProcedureToolResultSuccessModel {
    public enum ResultType: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case endProcedureSuccess = "end_procedure_success"
    }
}

extension ElevenLabs.EndProcedureToolResultSuccessModel {
    public enum Status: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case success
    }
}

extension ElevenLabs.EndProcedureToolResultSuccessModel {
    public enum CompletionBehavior: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case `continue`
        case endTurn
        case other(String)
    }
}
