public import ElevenLabs_Types_1
public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct WhatsAppCallPermissionRequest: Hashable, Sendable, JSON.Coded {
        public var state: ElevenLabs.WhatsAppCallPermissionRequest.State
        public var requestedAtUnix: Int64?
        public var respondedAtUnix: Int64?
        public var permanent: Bool?
        public var grantedByUserCall: Bool?

        public init(state: ElevenLabs.WhatsAppCallPermissionRequest.State, requestedAtUnix: Int64? = nil, respondedAtUnix: Int64? = nil, permanent: Bool? = nil, grantedByUserCall: Bool? = nil) {
            self.state = state
            self.requestedAtUnix = requestedAtUnix
            self.respondedAtUnix = respondedAtUnix
            self.permanent = permanent
            self.grantedByUserCall = grantedByUserCall
        }
    }
}

extension ElevenLabs.WhatsAppCallPermissionRequest.State {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "blocked": .blocked
            case "sent": .sent
            case "accepted": .accepted
            case "declined": .declined
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .blocked: "blocked"
        case .sent: "sent"
        case .accepted: "accepted"
        case .declined: "declined"
        case .other(let value): value
        }
    }
}

extension ElevenLabs.WhatsAppCallPermissionRequest {
    public enum State: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case blocked
        case sent
        case accepted
        case declined
        case other(String)
    }
}
