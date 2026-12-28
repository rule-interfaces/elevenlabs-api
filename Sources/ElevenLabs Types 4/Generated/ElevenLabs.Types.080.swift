public import ElevenLabs_Types_1
public import ElevenLabs_Types_2
public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TicketStatusChangedEventResponse: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var visibility: ElevenLabs.TicketStatusChangedEventResponse.Visibility
        public var author: ElevenLabs.TicketStatusChangedEventResponse.Author
        public var createdAtUnixSecs: Int64
        public let type: ElevenLabs.TicketStatusChangedEventResponse.TypeValue
        public var before: ElevenLabs.TicketStatusChangedEventResponse.Before
        public var after: ElevenLabs.TicketStatusChangedEventResponse.After

        public init(
            id: String,
            visibility: ElevenLabs.TicketStatusChangedEventResponse.Visibility,
            author: ElevenLabs.TicketStatusChangedEventResponse.Author,
            createdAtUnixSecs: Int64,
            before: ElevenLabs.TicketStatusChangedEventResponse.Before,
            after: ElevenLabs.TicketStatusChangedEventResponse.After
        ) {
            self.id = id
            self.visibility = visibility
            self.author = author
            self.createdAtUnixSecs = createdAtUnixSecs
            self.before = before
            self.after = after
            self.type = .statusChanged
        }

        private init(
            id: String,
            visibility: ElevenLabs.TicketStatusChangedEventResponse.Visibility,
            author: ElevenLabs.TicketStatusChangedEventResponse.Author,
            createdAtUnixSecs: Int64,
            type: ElevenLabs.TicketStatusChangedEventResponse.TypeValue,
            before: ElevenLabs.TicketStatusChangedEventResponse.Before,
            after: ElevenLabs.TicketStatusChangedEventResponse.After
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

extension ElevenLabs.TicketStatusChangedEventResponse.Visibility {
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

extension ElevenLabs.TicketStatusChangedEventResponse.Author {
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

extension ElevenLabs.TicketStatusChangedEventResponse.TypeValue {
    public var description: String { rawValue }
}

extension ElevenLabs.TicketStatusChangedEventResponse.Before {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "open": .open
            case "pending": .pending
            case "waiting": .waiting
            case "resolved": .resolved
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .open: "open"
        case .pending: "pending"
        case .waiting: "waiting"
        case .resolved: "resolved"
        case .other(let value): value
        }
    }
}

extension ElevenLabs.TicketStatusChangedEventResponse.After {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "open": .open
            case "pending": .pending
            case "waiting": .waiting
            case "resolved": .resolved
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .open: "open"
        case .pending: "pending"
        case .waiting: "waiting"
        case .resolved: "resolved"
        case .other(let value): value
        }
    }
}

extension ElevenLabs.TicketStatusChangedEventResponse {
    public enum Visibility: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case `public`
        case `internal`
        case other(String)
    }
}

extension ElevenLabs.TicketStatusChangedEventResponse {
    public enum Author: Hashable, Sendable, JSON.Coded {
        indirect case ticketEventRequesterAuthorResponse(ElevenLabs.TicketEventRequesterAuthorResponse)
        indirect case ticketEventThirdPartyAuthorResponse(ElevenLabs.TicketEventThirdPartyAuthorResponse)
        indirect case ticketEventAiAgentAuthorResponse(ElevenLabs.TicketEventAIAgentAuthorResponse)
        indirect case ticketEventHumanAgentAuthorResponse(ElevenLabs.TicketEventHumanAgentAuthorResponse)
        case other(JSON)
    }
}

extension ElevenLabs.TicketStatusChangedEventResponse {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case statusChanged = "status_changed"
    }
}

extension ElevenLabs.TicketStatusChangedEventResponse {
    public enum Before: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case open
        case pending
        case waiting
        case resolved
        case other(String)
    }
}

extension ElevenLabs.TicketStatusChangedEventResponse {
    public enum After: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case open
        case pending
        case waiting
        case resolved
        case other(String)
    }
}
