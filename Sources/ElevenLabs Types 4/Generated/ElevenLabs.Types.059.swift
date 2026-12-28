import Coder_Macros
public import ElevenLabs_Types_1
public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct WorkflowStartProcedureNodeModelInput: Hashable, Sendable, JSON.Coded {
        @Absent(ElevenLabs.WorkflowStartProcedureNodeModelInput.TypeValue.startProcedure)
        public let type: ElevenLabs.WorkflowStartProcedureNodeModelInput.TypeValue
        public var procedureId: String
        public var label: String?
        public var position: ElevenLabs.PositionInput?
        public var edgeOrder: [String]?

        public init(procedureId: String, label: String? = nil, position: ElevenLabs.PositionInput? = nil, edgeOrder: [String]? = nil) {
            self.procedureId = procedureId
            self.label = label
            self.position = position
            self.edgeOrder = edgeOrder
            self.type = .startProcedure
        }

        private init(type: ElevenLabs.WorkflowStartProcedureNodeModelInput.TypeValue, procedureId: String, label: String?, position: ElevenLabs.PositionInput?, edgeOrder: [String]?) {
            self.type = type
            self.procedureId = procedureId
            self.label = label
            self.position = position
            self.edgeOrder = edgeOrder
        }
    }
}

extension ElevenLabs.WorkflowStartProcedureNodeModelInput.TypeValue {
    public var description: String { rawValue }
}

extension ElevenLabs.WorkflowStartProcedureNodeModelInput {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case startProcedure = "start_procedure"
    }
}
