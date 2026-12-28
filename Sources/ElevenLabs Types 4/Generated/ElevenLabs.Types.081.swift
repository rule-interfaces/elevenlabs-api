public import ElevenLabs_Types_1
public import ElevenLabs_Types_2
public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TicketDeadlineChangedEventResponse: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var visibility: ElevenLabs.TicketDeadlineChangedEventResponse.Visibility
        public var author: ElevenLabs.TicketDeadlineChangedEventResponse.Author
        public var createdAtUnixSecs: Int64
        public let type: ElevenLabs.TicketDeadlineChangedEventResponse.TypeValue
        public var before: Int64?
        public var after: Int64?

        public init(
            id: String,
            visibility: ElevenLabs.TicketDeadlineChangedEventResponse.Visibility,
            author: ElevenLabs.TicketDeadlineChangedEventResponse.Author,
            createdAtUnixSecs: Int64,
            before: Int64? = nil,
            after: Int64? = nil
        ) {
            self.id = id
            self.visibility = visibility
            self.author = author
            self.createdAtUnixSecs = createdAtUnixSecs
            self.before = before
            self.after = after
            self.type = .deadlineChanged
        }

        private init(
            id: String,
            visibility: ElevenLabs.TicketDeadlineChangedEventResponse.Visibility,
            author: ElevenLabs.TicketDeadlineChangedEventResponse.Author,
            createdAtUnixSecs: Int64,
            type: ElevenLabs.TicketDeadlineChangedEventResponse.TypeValue,
            before: Int64?,
            after: Int64?
        ) {
            self.id = id
            self.visibility = visibility
            self.author = author
            self.createdAtUnixSecs = createdAtUnixSecs
            self.type = type
            self.before = before
            self.after = after
        }
    }
}

extension ElevenLabs.TicketDeadlineChangedEventResponse.Visibility {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "public": .`public`
            case "internal": .`internal`
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .`public`: "public"
        case .`internal`: "internal"
        case .other(let value): value
        }
    }
}

extension ElevenLabs.TicketDeadlineChangedEventResponse.Author {
    public static var coder: ElevenLabs.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["type"] == .string("third_party") { return .ticketEventThirdPartyAuthorResponse(try ElevenLabs.TicketEventThirdPartyAuthorResponse.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("ai_agent") { return .ticketEventAiAgentAuthorResponse(try ElevenLabs.TicketEventAIAgentAuthorResponse.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("human_agent") { return .ticketEventHumanAgentAuthorResponse(try ElevenLabs.TicketEventHumanAgentAuthorResponse.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("requester") { return .ticketEventRequesterAuthorResponse(try ElevenLabs.TicketEventRequesterAuthorResponse.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .ticketEventRequesterAuthorResponse(let value): try ElevenLabs.TicketEventRequesterAuthorResponse.coder.json(value)
                case .ticketEventThirdPartyAuthorResponse(let value): try ElevenLabs.TicketEventThirdPartyAuthorResponse.coder.json(value)
                case .ticketEventAiAgentAuthorResponse(let value): try ElevenLabs.TicketEventAIAgentAuthorResponse.coder.json(value)
                case .ticketEventHumanAgentAuthorResponse(let value): try ElevenLabs.TicketEventHumanAgentAuthorResponse.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension ElevenLabs.TicketDeadlineChangedEventResponse.TypeValue {
    public var description: String { rawValue }
}

extension ElevenLabs.TicketDeadlineChangedEventResponse {
    public enum Visibility: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case `public`
        case `internal`
        case other(String)
    }
}

extension ElevenLabs.TicketDeadlineChangedEventResponse {
    public enum Author: Hashable, Sendable, JSON.Coded {
        indirect case ticketEventRequesterAuthorResponse(ElevenLabs.TicketEventRequesterAuthorResponse)
        indirect case ticketEventThirdPartyAuthorResponse(ElevenLabs.TicketEventThirdPartyAuthorResponse)
        indirect case ticketEventAiAgentAuthorResponse(ElevenLabs.TicketEventAIAgentAuthorResponse)
        indirect case ticketEventHumanAgentAuthorResponse(ElevenLabs.TicketEventHumanAgentAuthorResponse)
        case other(JSON)
    }
}

extension ElevenLabs.TicketDeadlineChangedEventResponse {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case deadlineChanged = "deadline_changed"
    }
}
