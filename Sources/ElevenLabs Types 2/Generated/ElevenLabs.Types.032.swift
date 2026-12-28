public import ElevenLabs_Types_1
public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TranscriptEditError: Hashable, Sendable, JSON.Coded {
        public let kind: ElevenLabs.TranscriptEditError.Kind
        public let errorType: ElevenLabs.TranscriptEditError.ErrorType
        public var message: String

        public init(message: String) {
            self.message = message
            self.kind = .error
            self.errorType = .editFailed
        }

        private init(kind: ElevenLabs.TranscriptEditError.Kind, errorType: ElevenLabs.TranscriptEditError.ErrorType, message: String) {
            self.kind = kind
            self.errorType = errorType
            self.message = message
        }
    }
}

extension ElevenLabs.TranscriptEditError.Kind {
    public var description: String { rawValue }
}

extension ElevenLabs.TranscriptEditError.ErrorType {
    public var description: String { rawValue }
}

extension ElevenLabs.TranscriptEditError {
    public enum Kind: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case error
    }
}

extension ElevenLabs.TranscriptEditError {
    public enum ErrorType: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case editFailed = "edit_failed"
    }
}
