public import ElevenLabs_Types
public import ElevenLabs_Types_1
public import ElevenLabs_Types_3
public import ElevenLabs_Types_4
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

extension ElevenLabsContracts2.V1.Convai {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct PhoneNumbers: PhoneNumbers.Interface, Sendable {
        public protocol Interface {
            var sipMessages: ElevenLabsContracts2.V1.Convai.PhoneNumbers.SipMessages { get }
            func list(_ query: ElevenLabsContracts2.V1.Convai.PhoneNumbers.Request.ListQuery) async throws(ElevenLabs.Failure) -> [ElevenLabsContracts2.V1.Convai.PhoneNumbers.Reply.List]
            func create(_ request: ElevenLabsContracts2.V1.Convai.PhoneNumbers.Request.CreateBody) async throws(ElevenLabs.Failure) -> ElevenLabs.CreatePhoneNumberResponseModel
            func get(phoneNumberId: String) async throws(ElevenLabs.Failure) -> ElevenLabsContracts2.V1.Convai.PhoneNumbers.Reply.Get
            func update(
                phoneNumberId: String,
                _ request: ElevenLabsContracts2.V1.Convai.PhoneNumbers.Request.Update
            ) async throws(ElevenLabs.Failure) -> ElevenLabsContracts2.V1.Convai.PhoneNumbers.Reply.Update
            func delete(phoneNumberId: String) async throws(ElevenLabs.Failure) -> JSON
        }
    }
}

extension ElevenLabsContracts2.V1.Convai.PhoneNumbers: HTTP.Interface {}

extension ElevenLabsContracts2.V1.Convai.PhoneNumbers.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/convai/phone-numbers"
        HTTP.Query.form(ElevenLabsContracts2.V1.Convai.PhoneNumbers.Request.ListQuery.self)
    }
}

extension ElevenLabsContracts2.V1.Convai.PhoneNumbers.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/convai/phone-numbers"
        HTTP.Body.json(ElevenLabsContracts2.V1.Convai.PhoneNumbers.Request.CreateBody.self)
    }
}

extension ElevenLabsContracts2.V1.Convai.PhoneNumbers.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/convai/phone-numbers"
        \.phoneNumberId
    }
}

extension ElevenLabsContracts2.V1.Convai.PhoneNumbers.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "v1/convai/phone-numbers"
        \.phoneNumberId
        HTTP.Body.json(ElevenLabsContracts2.V1.Convai.PhoneNumbers.Request.Update.self)
    }
}

extension ElevenLabsContracts2.V1.Convai.PhoneNumbers.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "v1/convai/phone-numbers"
        \.phoneNumberId
    }
}

extension ElevenLabsContracts2.V1.Convai.PhoneNumbers {
    public enum Request {}
}

extension ElevenLabsContracts2.V1.Convai.PhoneNumbers.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var provider: ElevenLabsContracts2.V1.Convai.PhoneNumbers.Request.ListQuery.Provider?
        public var agentId: String?
        public var branchId: String?

        public init(provider: ElevenLabsContracts2.V1.Convai.PhoneNumbers.Request.ListQuery.Provider? = nil, agentId: String? = nil, branchId: String? = nil) {
            self.provider = provider
            self.agentId = agentId
            self.branchId = branchId
        }
    }
}

extension ElevenLabsContracts2.V1.Convai.PhoneNumbers.Request {
    public enum CreateBody: Hashable, Sendable, JSON.Coded {
        indirect case createTwilioPhoneNumberRequest(ElevenLabs.CreateTwilioPhoneNumberRequest)
        indirect case createExotelPhoneNumberRequest(ElevenLabs.CreateExotelPhoneNumberRequest)
        indirect case createSipTrunkPhoneNumberRequestV2(ElevenLabs.CreateSIPTrunkPhoneNumberRequestV2)
        case other(JSON)
    }
}

extension ElevenLabsContracts2.V1.Convai.PhoneNumbers.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var agentId: String?
        public var label: String?
        public var inboundTrunkConfig: ElevenLabs.InboundSIPTrunkConfigRequestModel?
        public var outboundTrunkConfig: ElevenLabs.OutboundSIPTrunkConfigRequestModel?
        public var livekitStack: ElevenLabsContracts2.V1.Convai.PhoneNumbers.Request.Update.LivekitStack?
        public var storeSipMessages: Bool?
        public var environment: String?
        public var branchId: String?

        public init(
            agentId: String? = nil,
            label: String? = nil,
            inboundTrunkConfig: ElevenLabs.InboundSIPTrunkConfigRequestModel? = nil,
            outboundTrunkConfig: ElevenLabs.OutboundSIPTrunkConfigRequestModel? = nil,
            livekitStack: ElevenLabsContracts2.V1.Convai.PhoneNumbers.Request.Update.LivekitStack? = nil,
            storeSipMessages: Bool? = nil,
            environment: String? = nil,
            branchId: String? = nil
        ) {
            self.agentId = agentId
            self.label = label
            self.inboundTrunkConfig = inboundTrunkConfig
            self.outboundTrunkConfig = outboundTrunkConfig
            self.livekitStack = livekitStack
            self.storeSipMessages = storeSipMessages
            self.environment = environment
            self.branchId = branchId
        }
    }
}

extension ElevenLabsContracts2.V1.Convai.PhoneNumbers {
    public enum Reply {}
}

extension ElevenLabsContracts2.V1.Convai.PhoneNumbers.Reply {
    public enum List: Hashable, Sendable, JSON.Coded {
        indirect case getPhoneNumberTwilioResponseModel(ElevenLabs.GetPhoneNumberTwilioResponseModel)
        indirect case getPhoneNumberExotelResponseModel(ElevenLabs.GetPhoneNumberExotelResponseModel)
        indirect case getPhoneNumberSipTrunkResponseModel(ElevenLabs.GetPhoneNumberSIPTrunkResponseModel)
        case other(JSON)
    }
}

extension ElevenLabsContracts2.V1.Convai.PhoneNumbers.Reply {
    public enum Get: Hashable, Sendable, JSON.Coded {
        indirect case getPhoneNumberTwilioResponseModel(ElevenLabs.GetPhoneNumberTwilioResponseModel)
        indirect case getPhoneNumberExotelResponseModel(ElevenLabs.GetPhoneNumberExotelResponseModel)
        indirect case getPhoneNumberSipTrunkResponseModel(ElevenLabs.GetPhoneNumberSIPTrunkResponseModel)
        case other(JSON)
    }
}

extension ElevenLabsContracts2.V1.Convai.PhoneNumbers.Reply {
    public enum Update: Hashable, Sendable, JSON.Coded {
        indirect case getPhoneNumberTwilioResponseModel(ElevenLabs.GetPhoneNumberTwilioResponseModel)
        indirect case getPhoneNumberExotelResponseModel(ElevenLabs.GetPhoneNumberExotelResponseModel)
        indirect case getPhoneNumberSipTrunkResponseModel(ElevenLabs.GetPhoneNumberSIPTrunkResponseModel)
        case other(JSON)
    }
}

extension ElevenLabsContracts2.V1.Convai.PhoneNumbers.Request.ListQuery.Provider {
    public var description: String { rawValue }
}

extension ElevenLabsContracts2.V1.Convai.PhoneNumbers.Request.ListQuery {
    public enum Provider: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case twilio
        case sipTrunk = "sip_trunk"
        case exotel
    }
}

extension ElevenLabsContracts2.V1.Convai.PhoneNumbers.Reply.List {
    public static var coder: ElevenLabs.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["provider"] == .string("sip_trunk") {
                    return .getPhoneNumberSipTrunkResponseModel(try ElevenLabs.GetPhoneNumberSIPTrunkResponseModel.coder.parse(json: json))
                }
                if json.isObject && json["provider"] == .string("twilio") { return .getPhoneNumberTwilioResponseModel(try ElevenLabs.GetPhoneNumberTwilioResponseModel.coder.parse(json: json)) }
                if json.isObject && json["provider"] == .string("exotel") { return .getPhoneNumberExotelResponseModel(try ElevenLabs.GetPhoneNumberExotelResponseModel.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .getPhoneNumberTwilioResponseModel(let value): try ElevenLabs.GetPhoneNumberTwilioResponseModel.coder.json(value)
                case .getPhoneNumberExotelResponseModel(let value): try ElevenLabs.GetPhoneNumberExotelResponseModel.coder.json(value)
                case .getPhoneNumberSipTrunkResponseModel(let value): try ElevenLabs.GetPhoneNumberSIPTrunkResponseModel.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension ElevenLabsContracts2.V1.Convai.PhoneNumbers.Request.CreateBody {
    public static var coder: ElevenLabs.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["provider"] == .string("exotel") { return .createExotelPhoneNumberRequest(try ElevenLabs.CreateExotelPhoneNumberRequest.coder.parse(json: json)) }
                if json.isObject && json["provider"] == .string("twilio") { return .createTwilioPhoneNumberRequest(try ElevenLabs.CreateTwilioPhoneNumberRequest.coder.parse(json: json)) }
                if json.isObject && json["provider"] == .string("sip_trunk") { return .createSipTrunkPhoneNumberRequestV2(try ElevenLabs.CreateSIPTrunkPhoneNumberRequestV2.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .createTwilioPhoneNumberRequest(let value): try ElevenLabs.CreateTwilioPhoneNumberRequest.coder.json(value)
                case .createExotelPhoneNumberRequest(let value): try ElevenLabs.CreateExotelPhoneNumberRequest.coder.json(value)
                case .createSipTrunkPhoneNumberRequestV2(let value): try ElevenLabs.CreateSIPTrunkPhoneNumberRequestV2.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension ElevenLabsContracts2.V1.Convai.PhoneNumbers.Reply.Get {
    public static var coder: ElevenLabs.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["provider"] == .string("sip_trunk") {
                    return .getPhoneNumberSipTrunkResponseModel(try ElevenLabs.GetPhoneNumberSIPTrunkResponseModel.coder.parse(json: json))
                }
                if json.isObject && json["provider"] == .string("twilio") { return .getPhoneNumberTwilioResponseModel(try ElevenLabs.GetPhoneNumberTwilioResponseModel.coder.parse(json: json)) }
                if json.isObject && json["provider"] == .string("exotel") { return .getPhoneNumberExotelResponseModel(try ElevenLabs.GetPhoneNumberExotelResponseModel.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .getPhoneNumberTwilioResponseModel(let value): try ElevenLabs.GetPhoneNumberTwilioResponseModel.coder.json(value)
                case .getPhoneNumberExotelResponseModel(let value): try ElevenLabs.GetPhoneNumberExotelResponseModel.coder.json(value)
                case .getPhoneNumberSipTrunkResponseModel(let value): try ElevenLabs.GetPhoneNumberSIPTrunkResponseModel.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension ElevenLabsContracts2.V1.Convai.PhoneNumbers.Request.Update.LivekitStack {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "standard": .standard
            case "static": .`static`
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .standard: "standard"
        case .`static`: "static"
        case .other(let value): value
        }
    }
}

extension ElevenLabsContracts2.V1.Convai.PhoneNumbers.Request.Update {
    public enum LivekitStack: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case standard
        case `static`
        case other(String)
    }
}

extension ElevenLabsContracts2.V1.Convai.PhoneNumbers.Reply.Update {
    public static var coder: ElevenLabs.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["provider"] == .string("sip_trunk") {
                    return .getPhoneNumberSipTrunkResponseModel(try ElevenLabs.GetPhoneNumberSIPTrunkResponseModel.coder.parse(json: json))
                }
                if json.isObject && json["provider"] == .string("twilio") { return .getPhoneNumberTwilioResponseModel(try ElevenLabs.GetPhoneNumberTwilioResponseModel.coder.parse(json: json)) }
                if json.isObject && json["provider"] == .string("exotel") { return .getPhoneNumberExotelResponseModel(try ElevenLabs.GetPhoneNumberExotelResponseModel.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .getPhoneNumberTwilioResponseModel(let value): try ElevenLabs.GetPhoneNumberTwilioResponseModel.coder.json(value)
                case .getPhoneNumberExotelResponseModel(let value): try ElevenLabs.GetPhoneNumberExotelResponseModel.coder.json(value)
                case .getPhoneNumberSipTrunkResponseModel(let value): try ElevenLabs.GetPhoneNumberSIPTrunkResponseModel.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
