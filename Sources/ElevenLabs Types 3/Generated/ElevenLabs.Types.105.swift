public import ElevenLabs_Types_1
public import ElevenLabs_Types_2
public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TicketAssigneeChangedEventResponse: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var visibility: ElevenLabs.TicketAssigneeChangedEventResponse.Visibility
        public var author: ElevenLabs.TicketAssigneeChangedEventResponse.Author
        public var createdAtUnixSecs: Int64
        public let type: ElevenLabs.TicketAssigneeChangedEventResponse.TypeValue
        public var before: ElevenLabs.TicketAssigneeChangedEventResponse.Before?
        public var after: ElevenLabs.TicketAssigneeChangedEventResponse.After?

        public init(
            id: String,
            visibility: ElevenLabs.TicketAssigneeChangedEventResponse.Visibility,
            author: ElevenLabs.TicketAssigneeChangedEventResponse.Author,
            createdAtUnixSecs: Int64,
            before: ElevenLabs.TicketAssigneeChangedEventResponse.Before? = nil,
            after: ElevenLabs.TicketAssigneeChangedEventResponse.After? = nil
        ) {
            self.id = id
            self.visibility = visibility
            self.author = author
            self.createdAtUnixSecs = createdAtUnixSecs
            self.before = before
            self.after = after
            self.type = .assigneeChanged
        }

        private init(
            id: String,
            visibility: ElevenLabs.TicketAssigneeChangedEventResponse.Visibility,
            author: ElevenLabs.TicketAssigneeChangedEventResponse.Author,
            createdAtUnixSecs: Int64,
            type: ElevenLabs.TicketAssigneeChangedEventResponse.TypeValue,
            before: ElevenLabs.TicketAssigneeChangedEventResponse.Before?,
            after: ElevenLabs.TicketAssigneeChangedEventResponse.After?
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

extension ElevenLabs.TicketAssigneeChangedEventResponse.Visibility {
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

extension ElevenLabs.TicketAssigneeChangedEventResponse.Author {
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

extension ElevenLabs.TicketAssigneeChangedEventResponse.TypeValue {
    public var description: String { rawValue }
}

extension ElevenLabs.TicketAssigneeChangedEventResponse.Before {
    public static var coder: ElevenLabs.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["type"] == .string("ai_agent") { return .ticketAiAgentAssigneeResponse(try ElevenLabs.TicketAIAgentAssigneeResponse.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("human_agent") { return .ticketHumanAgentAssigneeResponse(try ElevenLabs.TicketHumanAgentAssigneeResponse.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .ticketAiAgentAssigneeResponse(let value): try ElevenLabs.TicketAIAgentAssigneeResponse.coder.json(value)
                case .ticketHumanAgentAssigneeResponse(let value): try ElevenLabs.TicketHumanAgentAssigneeResponse.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension ElevenLabs.TicketAssigneeChangedEventResponse.After {
    public static var coder: ElevenLabs.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["type"] == .string("ai_agent") { return .ticketAiAgentAssigneeResponse(try ElevenLabs.TicketAIAgentAssigneeResponse.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("human_agent") { return .ticketHumanAgentAssigneeResponse(try ElevenLabs.TicketHumanAgentAssigneeResponse.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .ticketAiAgentAssigneeResponse(let value): try ElevenLabs.TicketAIAgentAssigneeResponse.coder.json(value)
                case .ticketHumanAgentAssigneeResponse(let value): try ElevenLabs.TicketHumanAgentAssigneeResponse.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension ElevenLabs.TicketAssigneeChangedEventResponse {
    public enum Visibility: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case `public`
        case `internal`
        case other(String)
    }
}

extension ElevenLabs.TicketAssigneeChangedEventResponse {
    public enum Author: Hashable, Sendable, JSON.Coded {
        indirect case ticketEventRequesterAuthorResponse(ElevenLabs.TicketEventRequesterAuthorResponse)
        indirect case ticketEventThirdPartyAuthorResponse(ElevenLabs.TicketEventThirdPartyAuthorResponse)
        indirect case ticketEventAiAgentAuthorResponse(ElevenLabs.TicketEventAIAgentAuthorResponse)
        indirect case ticketEventHumanAgentAuthorResponse(ElevenLabs.TicketEventHumanAgentAuthorResponse)
        case other(JSON)
    }
}

extension ElevenLabs.TicketAssigneeChangedEventResponse {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case assigneeChanged = "assignee_changed"
    }
}

extension ElevenLabs.TicketAssigneeChangedEventResponse {
    public enum Before: Hashable, Sendable, JSON.Coded {
        indirect case ticketAiAgentAssigneeResponse(ElevenLabs.TicketAIAgentAssigneeResponse)
        indirect case ticketHumanAgentAssigneeResponse(ElevenLabs.TicketHumanAgentAssigneeResponse)
        case other(JSON)
    }
}

extension ElevenLabs.TicketAssigneeChangedEventResponse {
    public enum After: Hashable, Sendable, JSON.Coded {
        indirect case ticketAiAgentAssigneeResponse(ElevenLabs.TicketAIAgentAssigneeResponse)
        indirect case ticketHumanAgentAssigneeResponse(ElevenLabs.TicketHumanAgentAssigneeResponse)
        case other(JSON)
    }
}
