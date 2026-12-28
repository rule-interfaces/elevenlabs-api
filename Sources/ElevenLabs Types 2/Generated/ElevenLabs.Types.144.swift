public import ElevenLabs_Types_1
public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RetryPolicy: Hashable, Sendable, JSON.Coded {
        public var retryDelaySeconds: Int64?
        public var maxShortRetries: Int64?
        public var maxTotalCalls: Int64?
        public var maxCallbacks: Int64?
        public var maxRedirects: Int64?
        public var intervalPlacement: ElevenLabs.RetryPolicy.IntervalPlacement?
        public var rotateStepSeconds: Int64?
        public var maxConsecutiveFailuresPerNumber: Int64?

        public init(
            retryDelaySeconds: Int64? = nil,
            maxShortRetries: Int64? = nil,
            maxTotalCalls: Int64? = nil,
            maxCallbacks: Int64? = nil,
            maxRedirects: Int64? = nil,
            intervalPlacement: ElevenLabs.RetryPolicy.IntervalPlacement? = nil,
            rotateStepSeconds: Int64? = nil,
            maxConsecutiveFailuresPerNumber: Int64? = nil
        ) {
            self.retryDelaySeconds = retryDelaySeconds
            self.maxShortRetries = maxShortRetries
            self.maxTotalCalls = maxTotalCalls
            self.maxCallbacks = maxCallbacks
            self.maxRedirects = maxRedirects
            self.intervalPlacement = intervalPlacement
            self.rotateStepSeconds = rotateStepSeconds
            self.maxConsecutiveFailuresPerNumber = maxConsecutiveFailuresPerNumber
        }
    }
}

extension ElevenLabs.RetryPolicy.IntervalPlacement {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "start": .start
            case "random": .random
            case "rotate": .rotate
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .start: "start"
        case .random: "random"
        case .rotate: "rotate"
        case .other(let value): value
        }
    }
}

extension ElevenLabs.RetryPolicy {
    public enum IntervalPlacement: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case start
        case random
        case rotate
        case other(String)
    }
}
