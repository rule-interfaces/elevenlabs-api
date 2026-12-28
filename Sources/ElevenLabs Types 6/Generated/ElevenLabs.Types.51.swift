public import ElevenLabs_Types_1
public import ElevenLabs_Types_4
public import ElevenLabs_Types_5
public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AgentWorkflowResponseModel: Hashable, Sendable, JSON.Coded {
        public var edges: [String: ElevenLabs.WorkflowEdgeModelOutput]
        public var nodes: [String: ElevenLabs.AgentWorkflowResponseModel.Nodes]
        public var preventSubagentLoops: Bool

        public init(edges: [String: ElevenLabs.WorkflowEdgeModelOutput], nodes: [String: ElevenLabs.AgentWorkflowResponseModel.Nodes], preventSubagentLoops: Bool) {
            self.edges = edges
            self.nodes = nodes
            self.preventSubagentLoops = preventSubagentLoops
        }
    }
}

extension ElevenLabs.AgentWorkflowResponseModel.Nodes {
    public static var coder: ElevenLabs.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["type"] == .string("say") { return .workflowSayNodeModelOutput(try ElevenLabs.WorkflowSayNodeModelOutput.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("override_agent") {
                    return .workflowOverrideAgentNodeModelOutput(try ElevenLabs.WorkflowOverrideAgentNodeModelOutput.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("phone_number") { return .workflowPhoneNumberNodeModelOutput(try ElevenLabs.WorkflowPhoneNumberNodeModelOutput.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("standalone_agent") {
                    return .workflowStandaloneAgentNodeModelOutput(try ElevenLabs.WorkflowStandaloneAgentNodeModelOutput.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("end") { return .workflowEndNodeModelOutput(try ElevenLabs.WorkflowEndNodeModelOutput.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("tool") { return .workflowToolNodeModelOutput(try ElevenLabs.WorkflowToolNodeModelOutput.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("start_procedure") {
                    return .workflowStartProcedureNodeModelOutput(try ElevenLabs.WorkflowStartProcedureNodeModelOutput.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("update_state") { return .workflowUpdateStateNodeModelOutput(try ElevenLabs.WorkflowUpdateStateNodeModelOutput.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("start") { return .workflowStartNodeModelOutput(try ElevenLabs.WorkflowStartNodeModelOutput.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .workflowStartNodeModelOutput(let value): try ElevenLabs.WorkflowStartNodeModelOutput.coder.json(value)
                case .workflowEndNodeModelOutput(let value): try ElevenLabs.WorkflowEndNodeModelOutput.coder.json(value)
                case .workflowPhoneNumberNodeModelOutput(let value): try ElevenLabs.WorkflowPhoneNumberNodeModelOutput.coder.json(value)
                case .workflowOverrideAgentNodeModelOutput(let value): try ElevenLabs.WorkflowOverrideAgentNodeModelOutput.coder.json(value)
                case .workflowStandaloneAgentNodeModelOutput(let value): try ElevenLabs.WorkflowStandaloneAgentNodeModelOutput.coder.json(value)
                case .workflowToolNodeModelOutput(let value): try ElevenLabs.WorkflowToolNodeModelOutput.coder.json(value)
                case .workflowStartProcedureNodeModelOutput(let value): try ElevenLabs.WorkflowStartProcedureNodeModelOutput.coder.json(value)
                case .workflowSayNodeModelOutput(let value): try ElevenLabs.WorkflowSayNodeModelOutput.coder.json(value)
                case .workflowUpdateStateNodeModelOutput(let value): try ElevenLabs.WorkflowUpdateStateNodeModelOutput.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension ElevenLabs.AgentWorkflowResponseModel {
    public enum Nodes: Hashable, Sendable, JSON.Coded {
        indirect case workflowStartNodeModelOutput(ElevenLabs.WorkflowStartNodeModelOutput)
        indirect case workflowEndNodeModelOutput(ElevenLabs.WorkflowEndNodeModelOutput)
        indirect case workflowPhoneNumberNodeModelOutput(ElevenLabs.WorkflowPhoneNumberNodeModelOutput)
        indirect case workflowOverrideAgentNodeModelOutput(ElevenLabs.WorkflowOverrideAgentNodeModelOutput)
        indirect case workflowStandaloneAgentNodeModelOutput(ElevenLabs.WorkflowStandaloneAgentNodeModelOutput)
        indirect case workflowToolNodeModelOutput(ElevenLabs.WorkflowToolNodeModelOutput)
        indirect case workflowStartProcedureNodeModelOutput(ElevenLabs.WorkflowStartProcedureNodeModelOutput)
        indirect case workflowSayNodeModelOutput(ElevenLabs.WorkflowSayNodeModelOutput)
        indirect case workflowUpdateStateNodeModelOutput(ElevenLabs.WorkflowUpdateStateNodeModelOutput)
        case other(JSON)
    }
}
