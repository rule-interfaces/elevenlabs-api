import Coder_Macros
public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BackupLLMDefault: Hashable, Sendable, JSON.Coded {
        @Absent(ElevenLabs.BackupLLMDefault.Preference.`default`)
        public let preference: ElevenLabs.BackupLLMDefault.Preference

        public init() {
            self.preference = .`default`
        }

        private init(preference: ElevenLabs.BackupLLMDefault.Preference) {
            self.preference = preference
        }
    }
}

extension ElevenLabs.BackupLLMDefault.Preference {
    public var description: String { rawValue }
}

extension ElevenLabs.BackupLLMDefault {
    public enum Preference: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case `default`
    }
}
