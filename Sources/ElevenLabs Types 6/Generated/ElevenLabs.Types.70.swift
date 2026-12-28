public import ElevenLabs_Types_1
public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct WorkflowOverrideAgentNodeModelOutput: Hashable, Sendable, JSON.Coded {
        public let type: ElevenLabs.WorkflowOverrideAgentNodeModelOutput.TypeValue
        public var position: ElevenLabs.PositionOutput
        public var edgeOrder: [String]
        public var conversationConfig: ElevenLabs.ConversationalConfigAPIModelWorkflowOverrideOutput
        public var additionalPrompt: String
        public var additionalKnowledgeBase: [ElevenLabs.KnowledgeBaseLocator]
        public var additionalToolIds: [String]
        public var entryBehavior: ElevenLabs.WorkflowOverrideAgentNodeModelOutput.EntryBehavior
        public var allowInterruptionsOnEntry: Bool
        public var label: String?

        @inline(never)
        public init(
            position: ElevenLabs.PositionOutput,
            edgeOrder: [String],
            conversationConfig: ElevenLabs.ConversationalConfigAPIModelWorkflowOverrideOutput,
            additionalPrompt: String,
            additionalKnowledgeBase: [ElevenLabs.KnowledgeBaseLocator],
            additionalToolIds: [String],
            entryBehavior: ElevenLabs.WorkflowOverrideAgentNodeModelOutput.EntryBehavior,
            allowInterruptionsOnEntry: Bool,
            label: String? = nil
        ) {
            self.position = position
            self.edgeOrder = edgeOrder
            self.conversationConfig = conversationConfig
            self.additionalPrompt = additionalPrompt
            self.additionalKnowledgeBase = additionalKnowledgeBase
            self.additionalToolIds = additionalToolIds
            self.entryBehavior = entryBehavior
            self.allowInterruptionsOnEntry = allowInterruptionsOnEntry
            self.label = label
            self.type = .overrideAgent
        }

        private init(
            type: ElevenLabs.WorkflowOverrideAgentNodeModelOutput.TypeValue,
            position: ElevenLabs.PositionOutput,
            edgeOrder: [String],
            conversationConfig: ElevenLabs.ConversationalConfigAPIModelWorkflowOverrideOutput,
            additionalPrompt: String,
            additionalKnowledgeBase: [ElevenLabs.KnowledgeBaseLocator],
            additionalToolIds: [String],
            entryBehavior: ElevenLabs.WorkflowOverrideAgentNodeModelOutput.EntryBehavior,
            allowInterruptionsOnEntry: Bool,
            label: String?
        ) {
            self.type = type
            self.position = position
            self.edgeOrder = edgeOrder
            self.conversationConfig = conversationConfig
            self.additionalPrompt = additionalPrompt
            self.additionalKnowledgeBase = additionalKnowledgeBase
            self.additionalToolIds = additionalToolIds
            self.entryBehavior = entryBehavior
            self.allowInterruptionsOnEntry = allowInterruptionsOnEntry
            self.label = label
        }
    }
}

extension ElevenLabs.WorkflowOverrideAgentNodeModelOutput.TypeValue {
    public var description: String { rawValue }
}

extension ElevenLabs.WorkflowOverrideAgentNodeModelOutput.EntryBehavior {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "generate_immediately": .generateImmediately
            case "wait_for_user": .waitForUser
            case "auto": .auto
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .generateImmediately: "generate_immediately"
        case .waitForUser: "wait_for_user"
        case .auto: "auto"
        case .other(let value): value
        }
    }
}

extension ElevenLabs.WorkflowOverrideAgentNodeModelOutput {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case overrideAgent = "override_agent"
    }
}

extension ElevenLabs.WorkflowOverrideAgentNodeModelOutput {
    public enum EntryBehavior: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case generateImmediately
        case waitForUser
        case auto
        case other(String)
    }
}
