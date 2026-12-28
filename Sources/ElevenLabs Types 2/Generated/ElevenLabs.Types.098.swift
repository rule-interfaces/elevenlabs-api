public import ElevenLabs_Types_1
public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct VoicesNotPermittedWarning: Hashable, Sendable, JSON.Coded {
        public let type: ElevenLabs.VoicesNotPermittedWarning.TypeValue
        public var speakerIds: [String]
        public var message: String

        public init(speakerIds: [String], message: String) {
            self.speakerIds = speakerIds
            self.message = message
            self.type = .voicesNotPermitted
        }

        private init(type: ElevenLabs.VoicesNotPermittedWarning.TypeValue, speakerIds: [String], message: String) {
            self.type = type
            self.speakerIds = speakerIds
            self.message = message
        }
    }
}

extension ElevenLabs.VoicesNotPermittedWarning.TypeValue {
    public var description: String { rawValue }
}

extension ElevenLabs.VoicesNotPermittedWarning {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case voicesNotPermitted = "voices_not_permitted"
    }
}
