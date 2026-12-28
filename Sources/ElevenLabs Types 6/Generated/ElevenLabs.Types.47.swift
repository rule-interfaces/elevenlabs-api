import Coder_Macros
public import ElevenLabs_Types_1
public import ElevenLabs_Types_2
public import ElevenLabs_Types_3
public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct WorkflowSayNodeModelInput: Hashable, Sendable, JSON.Coded {
        @Absent(ElevenLabs.WorkflowSayNodeModelInput.TypeValue.say)
        public let type: ElevenLabs.WorkflowSayNodeModelInput.TypeValue
        public var message: ElevenLabs.WorkflowSayNodeModelInput.Message
        public var label: String?
        public var position: ElevenLabs.PositionInput?
        public var edgeOrder: [String]?
        public var conversationConfig: ElevenLabs.ConversationalConfigAPIModelWorkflowOverrideInput?
        public var additionalPrompt: String?
        public var additionalKnowledgeBase: [ElevenLabs.KnowledgeBaseLocator]?
        public var additionalToolIds: [String]?
        public var waitForSpeechCompletion: Bool?
        public var waitForUserResponse: Bool?

        @inline(never)
        public init(
            message: ElevenLabs.WorkflowSayNodeModelInput.Message,
            label: String? = nil,
            position: ElevenLabs.PositionInput? = nil,
            edgeOrder: [String]? = nil,
            conversationConfig: ElevenLabs.ConversationalConfigAPIModelWorkflowOverrideInput? = nil,
            additionalPrompt: String? = nil,
            additionalKnowledgeBase: [ElevenLabs.KnowledgeBaseLocator]? = nil,
            additionalToolIds: [String]? = nil,
            waitForSpeechCompletion: Bool? = nil,
            waitForUserResponse: Bool? = nil
        ) {
            self.message = message
            self.label = label
            self.position = position
            self.edgeOrder = edgeOrder
            self.conversationConfig = conversationConfig
            self.additionalPrompt = additionalPrompt
            self.additionalKnowledgeBase = additionalKnowledgeBase
            self.additionalToolIds = additionalToolIds
            self.waitForSpeechCompletion = waitForSpeechCompletion
            self.waitForUserResponse = waitForUserResponse
            self.type = .say
        }

        private init(
            type: ElevenLabs.WorkflowSayNodeModelInput.TypeValue,
            message: ElevenLabs.WorkflowSayNodeModelInput.Message,
            label: String?,
            position: ElevenLabs.PositionInput?,
            edgeOrder: [String]?,
            conversationConfig: ElevenLabs.ConversationalConfigAPIModelWorkflowOverrideInput?,
            additionalPrompt: String?,
            additionalKnowledgeBase: [ElevenLabs.KnowledgeBaseLocator]?,
            additionalToolIds: [String]?,
            waitForSpeechCompletion: Bool?,
            waitForUserResponse: Bool?
        ) {
            self.type = type
            self.message = message
            self.label = label
            self.position = position
            self.edgeOrder = edgeOrder
            self.conversationConfig = conversationConfig
            self.additionalPrompt = additionalPrompt
            self.additionalKnowledgeBase = additionalKnowledgeBase
            self.additionalToolIds = additionalToolIds
            self.waitForSpeechCompletion = waitForSpeechCompletion
            self.waitForUserResponse = waitForUserResponse
        }
    }
}

extension ElevenLabs.WorkflowSayNodeModelInput.TypeValue {
    public var description: String { rawValue }
}

extension ElevenLabs.WorkflowSayNodeModelInput.Message {
    public static var coder: ElevenLabs.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["type"] == .string("literal") { return .sayNodeLiteralMessageInput(try ElevenLabs.SayNodeLiteralMessageInput.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("prompt") { return .sayNodePromptMessageInput(try ElevenLabs.SayNodePromptMessageInput.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .sayNodeLiteralMessageInput(let value): try ElevenLabs.SayNodeLiteralMessageInput.coder.json(value)
                case .sayNodePromptMessageInput(let value): try ElevenLabs.SayNodePromptMessageInput.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension ElevenLabs.WorkflowSayNodeModelInput {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case say
    }
}

extension ElevenLabs.WorkflowSayNodeModelInput {
    public enum Message: Hashable, Sendable, JSON.Coded {
        indirect case sayNodeLiteralMessageInput(ElevenLabs.SayNodeLiteralMessageInput)
        indirect case sayNodePromptMessageInput(ElevenLabs.SayNodePromptMessageInput)
        case other(JSON)
    }
}
