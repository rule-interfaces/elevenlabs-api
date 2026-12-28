import Coder_Macros
public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BackupLLMDisabled: Hashable, Sendable, JSON.Coded {
        @Absent(ElevenLabs.BackupLLMDisabled.Preference.disabled)
        public let preference: ElevenLabs.BackupLLMDisabled.Preference

        public init() {
            self.preference = .disabled
        }

        private init(preference: ElevenLabs.BackupLLMDisabled.Preference) {
            self.preference = preference
        }
    }
}

extension ElevenLabs.BackupLLMDisabled.Preference {
    public var description: String { rawValue }
}

extension ElevenLabs.BackupLLMDisabled {
    public enum Preference: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case disabled
    }
}
