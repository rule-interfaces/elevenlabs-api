public import ElevenLabs_Types
public import ElevenLabs_Types_1
public import ElevenLabs_Types_2
public import ElevenLabs_Types_5
public import Form
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension ElevenLabsContracts5.V1.Reception.Reseller {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct WelcomeEmail: WelcomeEmail.Interface, Sendable {
        public protocol Interface {
            var reset: ElevenLabsContracts5.V1.Reception.Reseller.WelcomeEmail.Reset { get }
            func get(_ query: ElevenLabsContracts5.V1.Reception.Reseller.WelcomeEmail.Request.GetQuery) async throws(ElevenLabs.Failure) -> ElevenLabs.ResellerWelcomeEmailResponse
            func replace(
                _ query: ElevenLabsContracts5.V1.Reception.Reseller.WelcomeEmail.Request.ReplaceQuery,
                _ request: ElevenLabsContracts5.V1.Reception.Reseller.WelcomeEmail.Request.Replace
            ) async throws(ElevenLabs.Failure) -> ElevenLabs.ResellerWelcomeEmailResponse
        }
    }
}

extension ElevenLabsContracts5.V1.Reception.Reseller.WelcomeEmail: HTTP.Interface {}

extension ElevenLabsContracts5.V1.Reception.Reseller.WelcomeEmail.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/reception/reseller/welcome-email"
        HTTP.Query.form(ElevenLabsContracts5.V1.Reception.Reseller.WelcomeEmail.Request.GetQuery.self)
    }
}

extension ElevenLabsContracts5.V1.Reception.Reseller.WelcomeEmail.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "v1/reception/reseller/welcome-email"
        HTTP.Query.form(ElevenLabsContracts5.V1.Reception.Reseller.WelcomeEmail.Request.ReplaceQuery.self)
        HTTP.Body.json(ElevenLabsContracts5.V1.Reception.Reseller.WelcomeEmail.Request.Replace.self)
    }
}

extension ElevenLabsContracts5.V1.Reception.Reseller.WelcomeEmail {
    public enum Request {}
}

extension ElevenLabsContracts5.V1.Reception.Reseller.WelcomeEmail.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var language: ElevenLabsContracts5.V1.Reception.Reseller.WelcomeEmail.Request.GetQuery.Language?

        public init(language: ElevenLabsContracts5.V1.Reception.Reseller.WelcomeEmail.Request.GetQuery.Language? = nil) {
            self.language = language
        }
    }
}

extension ElevenLabsContracts5.V1.Reception.Reseller.WelcomeEmail.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ReplaceQuery: Hashable, Sendable, Form.Coded {
        public var language: ElevenLabsContracts5.V1.Reception.Reseller.WelcomeEmail.Request.ReplaceQuery.Language?

        public init(language: ElevenLabsContracts5.V1.Reception.Reseller.WelcomeEmail.Request.ReplaceQuery.Language? = nil) {
            self.language = language
        }
    }
}

extension ElevenLabsContracts5.V1.Reception.Reseller.WelcomeEmail.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        public var detailsTable: [ElevenLabs.BookingDetailRow]?
        public var subject: [ElevenLabsContracts5.V1.Reception.Reseller.WelcomeEmail.Request.Replace.Subject]?
        public var heading: [ElevenLabsContracts5.V1.Reception.Reseller.WelcomeEmail.Request.Replace.Heading]?
        public var greeting: [ElevenLabsContracts5.V1.Reception.Reseller.WelcomeEmail.Request.Replace.Greeting]?
        public var intro: [ElevenLabsContracts5.V1.Reception.Reseller.WelcomeEmail.Request.Replace.Intro]?
        public var body: [ElevenLabsContracts5.V1.Reception.Reseller.WelcomeEmail.Request.Replace.Body]?
        public var ctaLabel: [ElevenLabsContracts5.V1.Reception.Reseller.WelcomeEmail.Request.Replace.CtaLabel]?
        public var closing: [ElevenLabsContracts5.V1.Reception.Reseller.WelcomeEmail.Request.Replace.Closing]?

        public init(
            detailsTable: [ElevenLabs.BookingDetailRow]? = nil,
            subject: [ElevenLabsContracts5.V1.Reception.Reseller.WelcomeEmail.Request.Replace.Subject]? = nil,
            heading: [ElevenLabsContracts5.V1.Reception.Reseller.WelcomeEmail.Request.Replace.Heading]? = nil,
            greeting: [ElevenLabsContracts5.V1.Reception.Reseller.WelcomeEmail.Request.Replace.Greeting]? = nil,
            intro: [ElevenLabsContracts5.V1.Reception.Reseller.WelcomeEmail.Request.Replace.Intro]? = nil,
            body: [ElevenLabsContracts5.V1.Reception.Reseller.WelcomeEmail.Request.Replace.Body]? = nil,
            ctaLabel: [ElevenLabsContracts5.V1.Reception.Reseller.WelcomeEmail.Request.Replace.CtaLabel]? = nil,
            closing: [ElevenLabsContracts5.V1.Reception.Reseller.WelcomeEmail.Request.Replace.Closing]? = nil
        ) {
            self.detailsTable = detailsTable
            self.subject = subject
            self.heading = heading
            self.greeting = greeting
            self.intro = intro
            self.body = body
            self.ctaLabel = ctaLabel
            self.closing = closing
        }
    }
}

extension ElevenLabsContracts5.V1.Reception.Reseller.WelcomeEmail.Request.GetQuery.Language {
    public var description: String { rawValue }
}

extension ElevenLabsContracts5.V1.Reception.Reseller.WelcomeEmail.Request.GetQuery {
    public enum Language: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case en
        case ptBr = "pt-br"
    }
}

extension ElevenLabsContracts5.V1.Reception.Reseller.WelcomeEmail.Request.ReplaceQuery.Language {
    public var description: String { rawValue }
}

extension ElevenLabsContracts5.V1.Reception.Reseller.WelcomeEmail.Request.ReplaceQuery {
    public enum Language: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case en
        case ptBr = "pt-br"
    }
}

extension ElevenLabsContracts5.V1.Reception.Reseller.WelcomeEmail.Request.Replace.Subject {
    public static var coder: ElevenLabs.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["type"] == .string("text") { return .textBlock(try ElevenLabs.TextBlock.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("placeholder") { return .placeholderBlock(try ElevenLabs.PlaceholderBlock.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .textBlock(let value): try ElevenLabs.TextBlock.coder.json(value)
                case .placeholderBlock(let value): try ElevenLabs.PlaceholderBlock.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension ElevenLabsContracts5.V1.Reception.Reseller.WelcomeEmail.Request.Replace.Heading {
    public static var coder: ElevenLabs.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["type"] == .string("text") { return .textBlock(try ElevenLabs.TextBlock.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("placeholder") { return .placeholderBlock(try ElevenLabs.PlaceholderBlock.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .textBlock(let value): try ElevenLabs.TextBlock.coder.json(value)
                case .placeholderBlock(let value): try ElevenLabs.PlaceholderBlock.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension ElevenLabsContracts5.V1.Reception.Reseller.WelcomeEmail.Request.Replace.Greeting {
    public static var coder: ElevenLabs.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["type"] == .string("text") { return .textBlock(try ElevenLabs.TextBlock.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("placeholder") { return .placeholderBlock(try ElevenLabs.PlaceholderBlock.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .textBlock(let value): try ElevenLabs.TextBlock.coder.json(value)
                case .placeholderBlock(let value): try ElevenLabs.PlaceholderBlock.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension ElevenLabsContracts5.V1.Reception.Reseller.WelcomeEmail.Request.Replace.Intro {
    public static var coder: ElevenLabs.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["type"] == .string("text") { return .textBlock(try ElevenLabs.TextBlock.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("placeholder") { return .placeholderBlock(try ElevenLabs.PlaceholderBlock.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .textBlock(let value): try ElevenLabs.TextBlock.coder.json(value)
                case .placeholderBlock(let value): try ElevenLabs.PlaceholderBlock.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension ElevenLabsContracts5.V1.Reception.Reseller.WelcomeEmail.Request.Replace.Body {
    public static var coder: ElevenLabs.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["type"] == .string("text") { return .textBlock(try ElevenLabs.TextBlock.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("placeholder") { return .placeholderBlock(try ElevenLabs.PlaceholderBlock.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .textBlock(let value): try ElevenLabs.TextBlock.coder.json(value)
                case .placeholderBlock(let value): try ElevenLabs.PlaceholderBlock.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension ElevenLabsContracts5.V1.Reception.Reseller.WelcomeEmail.Request.Replace.CtaLabel {
    public static var coder: ElevenLabs.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["type"] == .string("text") { return .textBlock(try ElevenLabs.TextBlock.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("placeholder") { return .placeholderBlock(try ElevenLabs.PlaceholderBlock.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .textBlock(let value): try ElevenLabs.TextBlock.coder.json(value)
                case .placeholderBlock(let value): try ElevenLabs.PlaceholderBlock.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension ElevenLabsContracts5.V1.Reception.Reseller.WelcomeEmail.Request.Replace.Closing {
    public static var coder: ElevenLabs.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["type"] == .string("text") { return .textBlock(try ElevenLabs.TextBlock.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("placeholder") { return .placeholderBlock(try ElevenLabs.PlaceholderBlock.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .textBlock(let value): try ElevenLabs.TextBlock.coder.json(value)
                case .placeholderBlock(let value): try ElevenLabs.PlaceholderBlock.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension ElevenLabsContracts5.V1.Reception.Reseller.WelcomeEmail.Request.Replace {
    public enum Subject: Hashable, Sendable, JSON.Coded {
        indirect case textBlock(ElevenLabs.TextBlock)
        indirect case placeholderBlock(ElevenLabs.PlaceholderBlock)
        case other(JSON)
    }
}

extension ElevenLabsContracts5.V1.Reception.Reseller.WelcomeEmail.Request.Replace {
    public enum Heading: Hashable, Sendable, JSON.Coded {
        indirect case textBlock(ElevenLabs.TextBlock)
        indirect case placeholderBlock(ElevenLabs.PlaceholderBlock)
        case other(JSON)
    }
}

extension ElevenLabsContracts5.V1.Reception.Reseller.WelcomeEmail.Request.Replace {
    public enum Greeting: Hashable, Sendable, JSON.Coded {
        indirect case textBlock(ElevenLabs.TextBlock)
        indirect case placeholderBlock(ElevenLabs.PlaceholderBlock)
        case other(JSON)
    }
}

extension ElevenLabsContracts5.V1.Reception.Reseller.WelcomeEmail.Request.Replace {
    public enum Intro: Hashable, Sendable, JSON.Coded {
        indirect case textBlock(ElevenLabs.TextBlock)
        indirect case placeholderBlock(ElevenLabs.PlaceholderBlock)
        case other(JSON)
    }
}

extension ElevenLabsContracts5.V1.Reception.Reseller.WelcomeEmail.Request.Replace {
    public enum Body: Hashable, Sendable, JSON.Coded {
        indirect case textBlock(ElevenLabs.TextBlock)
        indirect case placeholderBlock(ElevenLabs.PlaceholderBlock)
        case other(JSON)
    }
}

extension ElevenLabsContracts5.V1.Reception.Reseller.WelcomeEmail.Request.Replace {
    public enum CtaLabel: Hashable, Sendable, JSON.Coded {
        indirect case textBlock(ElevenLabs.TextBlock)
        indirect case placeholderBlock(ElevenLabs.PlaceholderBlock)
        case other(JSON)
    }
}

extension ElevenLabsContracts5.V1.Reception.Reseller.WelcomeEmail.Request.Replace {
    public enum Closing: Hashable, Sendable, JSON.Coded {
        indirect case textBlock(ElevenLabs.TextBlock)
        indirect case placeholderBlock(ElevenLabs.PlaceholderBlock)
        case other(JSON)
    }
}
