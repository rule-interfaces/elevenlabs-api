public import ElevenLabs_Types_1
public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SIPLogMessage: Hashable, Sendable, JSON.Coded {
        public var callId: String
        public var phoneNumbers: [String]
        public var localAddress: String
        public var remoteAddress: String
        public var transport: String
        public var rawMessage: String
        public var errorMessage: String
        public var direction: ElevenLabs.SIPLogMessage.Direction
        public var createdAtUnixMicro: Int64

        public init(
            callId: String,
            phoneNumbers: [String],
            localAddress: String,
            remoteAddress: String,
            transport: String,
            rawMessage: String,
            errorMessage: String,
            direction: ElevenLabs.SIPLogMessage.Direction,
            createdAtUnixMicro: Int64
        ) {
            self.callId = callId
            self.phoneNumbers = phoneNumbers
            self.localAddress = localAddress
            self.remoteAddress = remoteAddress
            self.transport = transport
            self.rawMessage = rawMessage
            self.errorMessage = errorMessage
            self.direction = direction
            self.createdAtUnixMicro = createdAtUnixMicro
        }
    }
}

extension ElevenLabs.SIPLogMessage.Direction {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "in": .`in`
            case "out": .out
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .`in`: "in"
        case .out: "out"
        case .other(let value): value
        }
    }
}

extension ElevenLabs.SIPLogMessage {
    public enum Direction: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case `in`
        case out
        case other(String)
    }
}
