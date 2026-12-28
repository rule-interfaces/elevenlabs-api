public import ElevenLabs_Types_1
public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ReceptionTranscriptTurn: Hashable, Sendable, JSON.Coded {
        public var role: ElevenLabs.ReceptionTranscriptTurn.Role
        public var message: String
        public var timeInCallSecs: Int64

        public init(role: ElevenLabs.ReceptionTranscriptTurn.Role, message: String, timeInCallSecs: Int64) {
            self.role = role
            self.message = message
            self.timeInCallSecs = timeInCallSecs
        }
    }
}

extension ElevenLabs.ReceptionTranscriptTurn.Role {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "receptionist": .receptionist
            case "caller": .caller
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .receptionist: "receptionist"
        case .caller: "caller"
        case .other(let value): value
        }
    }
}

extension ElevenLabs.ReceptionTranscriptTurn {
    public enum Role: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case receptionist
        case caller
        case other(String)
    }
}
