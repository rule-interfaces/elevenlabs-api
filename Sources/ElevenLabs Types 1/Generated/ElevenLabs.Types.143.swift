public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DependentPhoneNumberIdentifier: Hashable, Sendable, JSON.Coded {
        public var phoneNumberId: String
        public var phoneNumber: String
        public var label: String
        public var provider: ElevenLabs.DependentPhoneNumberIdentifier.Provider

        public init(phoneNumberId: String, phoneNumber: String, label: String, provider: ElevenLabs.DependentPhoneNumberIdentifier.Provider) {
            self.phoneNumberId = phoneNumberId
            self.phoneNumber = phoneNumber
            self.label = label
            self.provider = provider
        }
    }
}

extension ElevenLabs.DependentPhoneNumberIdentifier.Provider {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "twilio": .twilio
            case "sip_trunk": .sipTrunk
            case "exotel": .exotel
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .twilio: "twilio"
        case .sipTrunk: "sip_trunk"
        case .exotel: "exotel"
        case .other(let value): value
        }
    }
}

extension ElevenLabs.DependentPhoneNumberIdentifier {
    public enum Provider: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case twilio
        case sipTrunk
        case exotel
        case other(String)
    }
}
