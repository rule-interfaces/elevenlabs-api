public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PhoneDestinationOutput: Hashable, Sendable, JSON.Coded {
        public var destination: String
        public let type: ElevenLabs.PhoneDestinationOutput.TypeValue

        public init(destination: String) {
            self.destination = destination
            self.type = .phone
        }

        private init(destination: String, type: ElevenLabs.PhoneDestinationOutput.TypeValue) {
            self.destination = destination
            self.type = type
        }
    }
}

extension ElevenLabs.PhoneDestinationOutput.TypeValue {
    public var description: String { rawValue }
}

extension ElevenLabs.PhoneDestinationOutput {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case phone
    }
}
