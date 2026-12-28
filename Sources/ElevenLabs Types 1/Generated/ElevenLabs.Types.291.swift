import Coder_Macros
public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EndProcedureToolResultErrorModel: Hashable, Sendable, JSON.Coded {
        @Absent(ElevenLabs.EndProcedureToolResultErrorModel.ResultType.endProcedureError)
        public let resultType: ElevenLabs.EndProcedureToolResultErrorModel.ResultType
        public var status: ElevenLabs.EndProcedureToolResultErrorModel.Status
        public var message: String
        public var procedureId: String?

        public init(status: ElevenLabs.EndProcedureToolResultErrorModel.Status, message: String, procedureId: String? = nil) {
            self.status = status
            self.message = message
            self.procedureId = procedureId
            self.resultType = .endProcedureError
        }

        private init(resultType: ElevenLabs.EndProcedureToolResultErrorModel.ResultType, status: ElevenLabs.EndProcedureToolResultErrorModel.Status, message: String, procedureId: String?) {
            self.resultType = resultType
            self.status = status
            self.message = message
            self.procedureId = procedureId
        }
    }
}

extension ElevenLabs.EndProcedureToolResultErrorModel.ResultType {
    public var description: String { rawValue }
}

extension ElevenLabs.EndProcedureToolResultErrorModel.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "not_found": .notFound
            case "invalid_id": .invalidId
            case "not_active": .notActive
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .notFound: "not_found"
        case .invalidId: "invalid_id"
        case .notActive: "not_active"
        case .other(let value): value
        }
    }
}

extension ElevenLabs.EndProcedureToolResultErrorModel {
    public enum ResultType: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case endProcedureError = "end_procedure_error"
    }
}

extension ElevenLabs.EndProcedureToolResultErrorModel {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case notFound
        case invalidId
        case notActive
        case other(String)
    }
}
