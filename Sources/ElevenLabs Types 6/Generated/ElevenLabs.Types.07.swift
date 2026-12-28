public import ElevenLabs_Types_1
public import ElevenLabs_Types_4
public import ElevenLabs_Types_5
public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AgentWorkflowRequestModel: Hashable, Sendable, JSON.Coded {
        public var edges: [String: ElevenLabs.WorkflowEdgeModelInput]?
        public var nodes: [String: ElevenLabs.AgentWorkflowRequestModel.Nodes]?
        public var preventSubagentLoops: Bool?

        public init(edges: [String: ElevenLabs.WorkflowEdgeModelInput]? = nil, nodes: [String: ElevenLabs.AgentWorkflowRequestModel.Nodes]? = nil, preventSubagentLoops: Bool? = nil) {
            self.edges = edges
            self.nodes = nodes
            self.preventSubagentLoops = preventSubagentLoops
        }
    }
}

extension ElevenLabs.AgentWorkflowRequestModel.Nodes {
    public static var coder: ElevenLabs.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["type"] == .string("phone_number") { return .workflowPhoneNumberNodeModelInput(try ElevenLabs.WorkflowPhoneNumberNodeModelInput.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("start_procedure") {
                    return .workflowStartProcedureNodeModelInput(try ElevenLabs.WorkflowStartProcedureNodeModelInput.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("say") { return .workflowSayNodeModelInput(try ElevenLabs.WorkflowSayNodeModelInput.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("update_state") { return .workflowUpdateStateNodeModelInput(try ElevenLabs.WorkflowUpdateStateNodeModelInput.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("start") { return .workflowStartNodeModelInput(try ElevenLabs.WorkflowStartNodeModelInput.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("end") { return .workflowEndNodeModelInput(try ElevenLabs.WorkflowEndNodeModelInput.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("override_agent") {
                    return .workflowOverrideAgentNodeModelInput(try ElevenLabs.WorkflowOverrideAgentNodeModelInput.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("standalone_agent") {
                    return .workflowStandaloneAgentNodeModelInput(try ElevenLabs.WorkflowStandaloneAgentNodeModelInput.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("tool") { return .workflowToolNodeModelInput(try ElevenLabs.WorkflowToolNodeModelInput.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .workflowStartNodeModelInput(let value): try ElevenLabs.WorkflowStartNodeModelInput.coder.json(value)
                case .workflowEndNodeModelInput(let value): try ElevenLabs.WorkflowEndNodeModelInput.coder.json(value)
                case .workflowPhoneNumberNodeModelInput(let value): try ElevenLabs.WorkflowPhoneNumberNodeModelInput.coder.json(value)
                case .workflowOverrideAgentNodeModelInput(let value): try ElevenLabs.WorkflowOverrideAgentNodeModelInput.coder.json(value)
                case .workflowStandaloneAgentNodeModelInput(let value): try ElevenLabs.WorkflowStandaloneAgentNodeModelInput.coder.json(value)
                case .workflowToolNodeModelInput(let value): try ElevenLabs.WorkflowToolNodeModelInput.coder.json(value)
                case .workflowStartProcedureNodeModelInput(let value): try ElevenLabs.WorkflowStartProcedureNodeModelInput.coder.json(value)
                case .workflowSayNodeModelInput(let value): try ElevenLabs.WorkflowSayNodeModelInput.coder.json(value)
                case .workflowUpdateStateNodeModelInput(let value): try ElevenLabs.WorkflowUpdateStateNodeModelInput.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension ElevenLabs.AgentWorkflowRequestModel {
    public enum Nodes: Hashable, Sendable, JSON.Coded {
        indirect case workflowStartNodeModelInput(ElevenLabs.WorkflowStartNodeModelInput)
        indirect case workflowEndNodeModelInput(ElevenLabs.WorkflowEndNodeModelInput)
        indirect case workflowPhoneNumberNodeModelInput(ElevenLabs.WorkflowPhoneNumberNodeModelInput)
        indirect case workflowOverrideAgentNodeModelInput(ElevenLabs.WorkflowOverrideAgentNodeModelInput)
        indirect case workflowStandaloneAgentNodeModelInput(ElevenLabs.WorkflowStandaloneAgentNodeModelInput)
        indirect case workflowToolNodeModelInput(ElevenLabs.WorkflowToolNodeModelInput)
        indirect case workflowStartProcedureNodeModelInput(ElevenLabs.WorkflowStartProcedureNodeModelInput)
        indirect case workflowSayNodeModelInput(ElevenLabs.WorkflowSayNodeModelInput)
        indirect case workflowUpdateStateNodeModelInput(ElevenLabs.WorkflowUpdateStateNodeModelInput)
        case other(JSON)
    }
}
