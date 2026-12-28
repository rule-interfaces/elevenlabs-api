public import ElevenLabs_Types_1
public import ElevenLabs_Types_3
public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetPhoneNumbersPageResponseModel: Hashable, Sendable, JSON.Coded {
        public var phoneNumbers: [ElevenLabs.GetPhoneNumbersPageResponseModel.PhoneNumbers]
        public var nextCursor: String?
        public var hasMore: Bool?

        public init(phoneNumbers: [ElevenLabs.GetPhoneNumbersPageResponseModel.PhoneNumbers], nextCursor: String? = nil, hasMore: Bool? = nil) {
            self.phoneNumbers = phoneNumbers
            self.nextCursor = nextCursor
            self.hasMore = hasMore
        }
    }
}

extension ElevenLabs.GetPhoneNumbersPageResponseModel.PhoneNumbers {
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

extension ElevenLabs.GetPhoneNumbersPageResponseModel {
    public enum PhoneNumbers: Hashable, Sendable, JSON.Coded {
        indirect case getPhoneNumberTwilioResponseModel(ElevenLabs.GetPhoneNumberTwilioResponseModel)
        indirect case getPhoneNumberExotelResponseModel(ElevenLabs.GetPhoneNumberExotelResponseModel)
        indirect case getPhoneNumberSipTrunkResponseModel(ElevenLabs.GetPhoneNumberSIPTrunkResponseModel)
        case other(JSON)
    }
}
