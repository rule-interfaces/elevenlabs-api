public import ElevenLabs_Types_1
public import ElevenLabs_Types_2
public import ElevenLabs_Types_3
public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct WorkflowSayNodeModelOutput: Hashable, Sendable, JSON.Coded {
        public let type: ElevenLabs.WorkflowSayNodeModelOutput.TypeValue
        public var position: ElevenLabs.PositionOutput
        public var edgeOrder: [String]
        public var conversationConfig: ElevenLabs.ConversationalConfigAPIModelWorkflowOverrideOutput
        public var additionalPrompt: String
        public var additionalKnowledgeBase: [ElevenLabs.KnowledgeBaseLocator]
        public var additionalToolIds: [String]
        public var message: ElevenLabs.WorkflowSayNodeModelOutput.Message
        public var waitForSpeechCompletion: Bool
        public var waitForUserResponse: Bool
        public var label: String?

        @inline(never)
        public init(
            position: ElevenLabs.PositionOutput,
            edgeOrder: [String],
            conversationConfig: ElevenLabs.ConversationalConfigAPIModelWorkflowOverrideOutput,
            additionalPrompt: String,
            additionalKnowledgeBase: [ElevenLabs.KnowledgeBaseLocator],
            additionalToolIds: [String],
            message: ElevenLabs.WorkflowSayNodeModelOutput.Message,
            waitForSpeechCompletion: Bool,
            waitForUserResponse: Bool,
            label: String? = nil
        ) {
            self.position = position
            self.edgeOrder = edgeOrder
            self.conversationConfig = conversationConfig
            self.additionalPrompt = additionalPrompt
            self.additionalKnowledgeBase = additionalKnowledgeBase
            self.additionalToolIds = additionalToolIds
            self.message = message
            self.waitForSpeechCompletion = waitForSpeechCompletion
            self.waitForUserResponse = waitForUserResponse
            self.label = label
            self.type = .say
        }

        private init(
            type: ElevenLabs.WorkflowSayNodeModelOutput.TypeValue,
            position: ElevenLabs.PositionOutput,
            edgeOrder: [String],
            conversationConfig: ElevenLabs.ConversationalConfigAPIModelWorkflowOverrideOutput,
            additionalPrompt: String,
            additionalKnowledgeBase: [ElevenLabs.KnowledgeBaseLocator],
            additionalToolIds: [String],
            message: ElevenLabs.WorkflowSayNodeModelOutput.Message,
            waitForSpeechCompletion: Bool,
            waitForUserResponse: Bool,
            label: String?
        ) {
            self.type = type
            self.position = position
            self.edgeOrder = edgeOrder
            self.conversationConfig = conversationConfig
            self.additionalPrompt = additionalPrompt
            self.additionalKnowledgeBase = additionalKnowledgeBase
            self.additionalToolIds = additionalToolIds
            self.message = message
            self.waitForSpeechCompletion = waitForSpeechCompletion
            self.waitForUserResponse = waitForUserResponse
            self.label = label
        }
    }
}

extension ElevenLabs.WorkflowSayNodeModelOutput.TypeValue {
    public var description: String { rawValue }
}

extension ElevenLabs.WorkflowSayNodeModelOutput.Message {
    public static var coder: ElevenLabs.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["type"] == .string("literal") { return .sayNodeLiteralMessageOutput(try ElevenLabs.SayNodeLiteralMessageOutput.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("prompt") { return .sayNodePromptMessageOutput(try ElevenLabs.SayNodePromptMessageOutput.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .sayNodeLiteralMessageOutput(let value): try ElevenLabs.SayNodeLiteralMessageOutput.coder.json(value)
                case .sayNodePromptMessageOutput(let value): try ElevenLabs.SayNodePromptMessageOutput.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension ElevenLabs.WorkflowSayNodeModelOutput {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case say
    }
}

extension ElevenLabs.WorkflowSayNodeModelOutput {
    public enum Message: Hashable, Sendable, JSON.Coded {
        indirect case sayNodeLiteralMessageOutput(ElevenLabs.SayNodeLiteralMessageOutput)
        indirect case sayNodePromptMessageOutput(ElevenLabs.SayNodePromptMessageOutput)
        case other(JSON)
    }
}
