public import ElevenLabs_Types_1
public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AgentResponseClientEventData: Hashable, Sendable, JSON.Coded {
        public var agentResponse: String
        public var eventId: Int64
        public var responseId: String
        public var inResponseToIds: [String]?
        public var responseType: ElevenLabs.AgentResponseClientEventData.ResponseType?
        public var attachments: [ElevenLabs.AgentResponseAttachment]?

        public init(
            agentResponse: String,
            eventId: Int64,
            responseId: String,
            inResponseToIds: [String]? = nil,
            responseType: ElevenLabs.AgentResponseClientEventData.ResponseType? = nil,
            attachments: [ElevenLabs.AgentResponseAttachment]? = nil
        ) {
            self.agentResponse = agentResponse
            self.eventId = eventId
            self.responseId = responseId
            self.inResponseToIds = inResponseToIds
            self.responseType = responseType
            self.attachments = attachments
        }
    }
}

extension ElevenLabs.AgentResponseClientEventData.ResponseType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "text": .text
            case "voice": .voice
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .text: "text"
        case .voice: "voice"
        case .other(let value): value
        }
    }
}

extension ElevenLabs.AgentResponseClientEventData {
    public enum ResponseType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case text
        case voice
        case other(String)
    }
}
