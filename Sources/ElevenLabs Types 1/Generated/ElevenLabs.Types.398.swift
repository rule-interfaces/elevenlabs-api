import Coder_Macros
public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PhoneDestinationInput: Hashable, Sendable, JSON.Coded {
        public var destination: String
        @Absent(ElevenLabs.PhoneDestinationInput.TypeValue.phone)
        public let type: ElevenLabs.PhoneDestinationInput.TypeValue

        public init(destination: String) {
            self.destination = destination
            self.type = .phone
        }

        private init(destination: String, type: ElevenLabs.PhoneDestinationInput.TypeValue) {
            self.destination = destination
            self.type = type
        }
    }
}

extension ElevenLabs.PhoneDestinationInput.TypeValue {
    public var description: String { rawValue }
}

extension ElevenLabs.PhoneDestinationInput {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case phone
    }
}
