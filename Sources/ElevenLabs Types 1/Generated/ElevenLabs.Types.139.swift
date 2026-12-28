import Coder_Macros
public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BinaryScoring: Hashable, Sendable, JSON.Coded {
        @Absent(ElevenLabs.BinaryScoring.Mode.binary)
        public let mode: ElevenLabs.BinaryScoring.Mode

        public init() {
            self.mode = .binary
        }

        private init(mode: ElevenLabs.BinaryScoring.Mode) {
            self.mode = mode
        }
    }
}

extension ElevenLabs.BinaryScoring.Mode {
    public var description: String { rawValue }
}

extension ElevenLabs.BinaryScoring {
    public enum Mode: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case binary
    }
}
