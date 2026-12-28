public import ElevenLabs_Types_1
public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct WorkflowStartProcedureNodeModelOutput: Hashable, Sendable, JSON.Coded {
        public let type: ElevenLabs.WorkflowStartProcedureNodeModelOutput.TypeValue
        public var position: ElevenLabs.PositionOutput
        public var edgeOrder: [String]
        public var procedureId: String
        public var label: String?

        public init(position: ElevenLabs.PositionOutput, edgeOrder: [String], procedureId: String, label: String? = nil) {
            self.position = position
            self.edgeOrder = edgeOrder
            self.procedureId = procedureId
            self.label = label
            self.type = .startProcedure
        }

        private init(type: ElevenLabs.WorkflowStartProcedureNodeModelOutput.TypeValue, position: ElevenLabs.PositionOutput, edgeOrder: [String], procedureId: String, label: String?) {
            self.type = type
            self.position = position
            self.edgeOrder = edgeOrder
            self.procedureId = procedureId
            self.label = label
        }
    }
}

extension ElevenLabs.WorkflowStartProcedureNodeModelOutput.TypeValue {
    public var description: String { rawValue }
}

extension ElevenLabs.WorkflowStartProcedureNodeModelOutput {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case startProcedure = "start_procedure"
    }
}
