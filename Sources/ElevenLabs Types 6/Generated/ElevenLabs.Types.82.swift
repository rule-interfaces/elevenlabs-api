public import ElevenLabs_Types_1
public import ElevenLabs_Types_2
public import ElevenLabs_Types_5
public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SubagentConfigOutput: Hashable, Sendable, JSON.Coded {
        public var agents: [ElevenLabs.SubAgentOutput]?
        public var selfSubagent: ElevenLabs.SelfSubagent?
        public var preToolSpeech: ElevenLabs.SubagentConfigOutput.PreToolSpeech?

        public init(agents: [ElevenLabs.SubAgentOutput]? = nil, selfSubagent: ElevenLabs.SelfSubagent? = nil, preToolSpeech: ElevenLabs.SubagentConfigOutput.PreToolSpeech? = nil) {
            self.agents = agents
            self.selfSubagent = selfSubagent
            self.preToolSpeech = preToolSpeech
        }
    }
}

extension ElevenLabs.SubagentConfigOutput.PreToolSpeech {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "force": .force
            case "off": .off
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .force: "force"
        case .off: "off"
        case .other(let value): value
        }
    }
}

extension ElevenLabs.SubagentConfigOutput {
    public enum PreToolSpeech: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case force
        case off
        case other(String)
    }
}
