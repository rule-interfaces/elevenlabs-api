import Coder_Macros
public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PendingCancellationResponseModel: Hashable, Sendable, JSON.Coded {
        @Absent(ElevenLabs.PendingCancellationResponseModel.Kind.cancellation)
        public let kind: ElevenLabs.PendingCancellationResponseModel.Kind
        public var timestampSeconds: Int64

        public init(timestampSeconds: Int64) {
            self.timestampSeconds = timestampSeconds
            self.kind = .cancellation
        }

        private init(kind: ElevenLabs.PendingCancellationResponseModel.Kind, timestampSeconds: Int64) {
            self.kind = kind
            self.timestampSeconds = timestampSeconds
        }
    }
}

extension ElevenLabs.PendingCancellationResponseModel.Kind {
    public var description: String { rawValue }
}

extension ElevenLabs.PendingCancellationResponseModel {
    public enum Kind: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case cancellation
    }
}
