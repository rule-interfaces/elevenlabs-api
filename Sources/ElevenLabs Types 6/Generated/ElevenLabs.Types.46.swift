import Coder_Macros
public import ElevenLabs_Types_1
public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct WorkflowOverrideAgentNodeModelInput: Hashable, Sendable, JSON.Coded {
        @Absent(ElevenLabs.WorkflowOverrideAgentNodeModelInput.TypeValue.overrideAgent)
        public let type: ElevenLabs.WorkflowOverrideAgentNodeModelInput.TypeValue
        public var label: String?
        public var position: ElevenLabs.PositionInput?
        public var edgeOrder: [String]?
        public var conversationConfig: ElevenLabs.ConversationalConfigAPIModelWorkflowOverrideInput?
        public var additionalPrompt: String?
        public var additionalKnowledgeBase: [ElevenLabs.KnowledgeBaseLocator]?
        public var additionalToolIds: [String]?
        public var entryBehavior: ElevenLabs.WorkflowOverrideAgentNodeModelInput.EntryBehavior?
        public var allowInterruptionsOnEntry: Bool?

        @inline(never)
        public init(
            label: String? = nil,
            position: ElevenLabs.PositionInput? = nil,
            edgeOrder: [String]? = nil,
            conversationConfig: ElevenLabs.ConversationalConfigAPIModelWorkflowOverrideInput? = nil,
            additionalPrompt: String? = nil,
            additionalKnowledgeBase: [ElevenLabs.KnowledgeBaseLocator]? = nil,
            additionalToolIds: [String]? = nil,
            entryBehavior: ElevenLabs.WorkflowOverrideAgentNodeModelInput.EntryBehavior? = nil,
            allowInterruptionsOnEntry: Bool? = nil
        ) {
            self.label = label
            self.position = position
            self.edgeOrder = edgeOrder
            self.conversationConfig = conversationConfig
            self.additionalPrompt = additionalPrompt
            self.additionalKnowledgeBase = additionalKnowledgeBase
            self.additionalToolIds = additionalToolIds
            self.entryBehavior = entryBehavior
            self.allowInterruptionsOnEntry = allowInterruptionsOnEntry
            self.type = .overrideAgent
        }

        private init(
            type: ElevenLabs.WorkflowOverrideAgentNodeModelInput.TypeValue,
            label: String?,
            position: ElevenLabs.PositionInput?,
            edgeOrder: [String]?,
            conversationConfig: ElevenLabs.ConversationalConfigAPIModelWorkflowOverrideInput?,
            additionalPrompt: String?,
            additionalKnowledgeBase: [ElevenLabs.KnowledgeBaseLocator]?,
            additionalToolIds: [String]?,
            entryBehavior: ElevenLabs.WorkflowOverrideAgentNodeModelInput.EntryBehavior?,
            allowInterruptionsOnEntry: Bool?
        ) {
            self.type = type
            self.label = label
            self.position = position
            self.edgeOrder = edgeOrder
            self.conversationConfig = conversationConfig
            self.additionalPrompt = additionalPrompt
            self.additionalKnowledgeBase = additionalKnowledgeBase
            self.additionalToolIds = additionalToolIds
            self.entryBehavior = entryBehavior
            self.allowInterruptionsOnEntry = allowInterruptionsOnEntry
        }
    }
}

extension ElevenLabs.WorkflowOverrideAgentNodeModelInput.TypeValue {
    public var description: String { rawValue }
}

extension ElevenLabs.WorkflowOverrideAgentNodeModelInput.EntryBehavior {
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

extension ElevenLabs.WorkflowOverrideAgentNodeModelInput {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case overrideAgent = "override_agent"
    }
}

extension ElevenLabs.WorkflowOverrideAgentNodeModelInput {
    public enum EntryBehavior: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case generateImmediately
        case waitForUser
        case auto
        case other(String)
    }
}
