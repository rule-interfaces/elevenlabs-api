public import ElevenLabs_Types_1
public import ElevenLabs_Types_2
public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ResellerWelcomeCopy: Hashable, Sendable, JSON.Coded {
        public var detailsTable: [ElevenLabs.BookingDetailRow]?
        public var subject: [ElevenLabs.ResellerWelcomeCopy.Subject]?
        public var heading: [ElevenLabs.ResellerWelcomeCopy.Heading]?
        public var greeting: [ElevenLabs.ResellerWelcomeCopy.Greeting]?
        public var intro: [ElevenLabs.ResellerWelcomeCopy.Intro]?
        public var body: [ElevenLabs.ResellerWelcomeCopy.Body]?
        public var ctaLabel: [ElevenLabs.ResellerWelcomeCopy.CtaLabel]?
        public var closing: [ElevenLabs.ResellerWelcomeCopy.Closing]?

        public init(
            detailsTable: [ElevenLabs.BookingDetailRow]? = nil,
            subject: [ElevenLabs.ResellerWelcomeCopy.Subject]? = nil,
            heading: [ElevenLabs.ResellerWelcomeCopy.Heading]? = nil,
            greeting: [ElevenLabs.ResellerWelcomeCopy.Greeting]? = nil,
            intro: [ElevenLabs.ResellerWelcomeCopy.Intro]? = nil,
            body: [ElevenLabs.ResellerWelcomeCopy.Body]? = nil,
            ctaLabel: [ElevenLabs.ResellerWelcomeCopy.CtaLabel]? = nil,
            closing: [ElevenLabs.ResellerWelcomeCopy.Closing]? = nil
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

extension ElevenLabs.ResellerWelcomeCopy.Subject {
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

extension ElevenLabs.ResellerWelcomeCopy.Heading {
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

extension ElevenLabs.ResellerWelcomeCopy.Greeting {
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

extension ElevenLabs.ResellerWelcomeCopy.Intro {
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

extension ElevenLabs.ResellerWelcomeCopy.Body {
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

extension ElevenLabs.ResellerWelcomeCopy.CtaLabel {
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

extension ElevenLabs.ResellerWelcomeCopy.Closing {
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

extension ElevenLabs.ResellerWelcomeCopy {
    public enum Subject: Hashable, Sendable, JSON.Coded {
        indirect case textBlock(ElevenLabs.TextBlock)
        indirect case placeholderBlock(ElevenLabs.PlaceholderBlock)
        case other(JSON)
    }
}

extension ElevenLabs.ResellerWelcomeCopy {
    public enum Heading: Hashable, Sendable, JSON.Coded {
        indirect case textBlock(ElevenLabs.TextBlock)
        indirect case placeholderBlock(ElevenLabs.PlaceholderBlock)
        case other(JSON)
    }
}

extension ElevenLabs.ResellerWelcomeCopy {
    public enum Greeting: Hashable, Sendable, JSON.Coded {
        indirect case textBlock(ElevenLabs.TextBlock)
        indirect case placeholderBlock(ElevenLabs.PlaceholderBlock)
        case other(JSON)
    }
}

extension ElevenLabs.ResellerWelcomeCopy {
    public enum Intro: Hashable, Sendable, JSON.Coded {
        indirect case textBlock(ElevenLabs.TextBlock)
        indirect case placeholderBlock(ElevenLabs.PlaceholderBlock)
        case other(JSON)
    }
}

extension ElevenLabs.ResellerWelcomeCopy {
    public enum Body: Hashable, Sendable, JSON.Coded {
        indirect case textBlock(ElevenLabs.TextBlock)
        indirect case placeholderBlock(ElevenLabs.PlaceholderBlock)
        case other(JSON)
    }
}

extension ElevenLabs.ResellerWelcomeCopy {
    public enum CtaLabel: Hashable, Sendable, JSON.Coded {
        indirect case textBlock(ElevenLabs.TextBlock)
        indirect case placeholderBlock(ElevenLabs.PlaceholderBlock)
        case other(JSON)
    }
}

extension ElevenLabs.ResellerWelcomeCopy {
    public enum Closing: Hashable, Sendable, JSON.Coded {
        indirect case textBlock(ElevenLabs.TextBlock)
        indirect case placeholderBlock(ElevenLabs.PlaceholderBlock)
        case other(JSON)
    }
}
