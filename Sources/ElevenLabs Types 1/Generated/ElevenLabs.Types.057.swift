import Coder_Macros
public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OmitSchemaOverride: Hashable, Sendable, JSON.Coded {
        @Absent(ElevenLabs.OmitSchemaOverride.Source.omit)
        public let source: ElevenLabs.OmitSchemaOverride.Source

        public init() {
            self.source = .omit
        }

        private init(source: ElevenLabs.OmitSchemaOverride.Source) {
            self.source = source
        }
    }
}

extension ElevenLabs.OmitSchemaOverride.Source {
    public var description: String { rawValue }
}

extension ElevenLabs.OmitSchemaOverride {
    public enum Source: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case omit
    }
}

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ConvAISecretLocator: Hashable, Sendable, JSON.Coded {
        public var secretId: String

        public init(secretId: String) {
            self.secretId = secretId
        }
    }
}
