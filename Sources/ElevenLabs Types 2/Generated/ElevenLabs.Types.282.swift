import Coder_Macros
public import ElevenLabs_Types_1
public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct StartProcedureToolResultErrorModel: Hashable, Sendable, JSON.Coded {
        @Absent(ElevenLabs.StartProcedureToolResultErrorModel.ResultType.startProcedureError)
        public let resultType: ElevenLabs.StartProcedureToolResultErrorModel.ResultType
        public var status: ElevenLabs.StartProcedureToolResultErrorModel.Status
        public var message: String
        public var procedureId: String?

        public init(status: ElevenLabs.StartProcedureToolResultErrorModel.Status, message: String, procedureId: String? = nil) {
            self.status = status
            self.message = message
            self.procedureId = procedureId
            self.resultType = .startProcedureError
        }

        private init(resultType: ElevenLabs.StartProcedureToolResultErrorModel.ResultType, status: ElevenLabs.StartProcedureToolResultErrorModel.Status, message: String, procedureId: String?) {
            self.resultType = resultType
            self.status = status
            self.message = message
            self.procedureId = procedureId
        }
    }
}

extension ElevenLabs.StartProcedureToolResultErrorModel.ResultType {
    public var description: String { rawValue }
}

extension ElevenLabs.StartProcedureToolResultErrorModel.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "not_found": .notFound
            case "invalid_name": .invalidName
            case "already_active": .alreadyActive
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .notFound: "not_found"
        case .invalidName: "invalid_name"
        case .alreadyActive: "already_active"
        case .other(let value): value
        }
    }
}

extension ElevenLabs.StartProcedureToolResultErrorModel {
    public enum ResultType: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case startProcedureError = "start_procedure_error"
    }
}

extension ElevenLabs.StartProcedureToolResultErrorModel {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case notFound
        case invalidName
        case alreadyActive
        case other(String)
    }
}
