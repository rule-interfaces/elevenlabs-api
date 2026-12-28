public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ClipAnimation: Hashable, Sendable, JSON.Coded {
        public var enterEffect: ElevenLabs.ClipAnimation.EnterEffect?
        public var enterDurationMs: Int64?
        public var exitEffect: ElevenLabs.ClipAnimation.ExitEffect?
        public var exitDurationMs: Int64?

        public init(enterEffect: ElevenLabs.ClipAnimation.EnterEffect? = nil, enterDurationMs: Int64? = nil, exitEffect: ElevenLabs.ClipAnimation.ExitEffect? = nil, exitDurationMs: Int64? = nil) {
            self.enterEffect = enterEffect
            self.enterDurationMs = enterDurationMs
            self.exitEffect = exitEffect
            self.exitDurationMs = exitDurationMs
        }
    }
}

extension ElevenLabs.ClipAnimation.EnterEffect {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "none": .none
            case "fade": .fade
            case "float": .float
            case "gentle_float": .gentleFloat
            case "zoom_in": .zoomIn
            case "drop": .drop
            case "slide_left": .slideLeft
            case "slide_right": .slideRight
            case "slide_up": .slideUp
            case "slide_down": .slideDown
            case "pop": .pop
            case "bounce": .bounce
            case "spin": .spin
            case "slide_bounce": .slideBounce
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .none: "none"
        case .fade: "fade"
        case .float: "float"
        case .gentleFloat: "gentle_float"
        case .zoomIn: "zoom_in"
        case .drop: "drop"
        case .slideLeft: "slide_left"
        case .slideRight: "slide_right"
        case .slideUp: "slide_up"
        case .slideDown: "slide_down"
        case .pop: "pop"
        case .bounce: "bounce"
        case .spin: "spin"
        case .slideBounce: "slide_bounce"
        case .other(let value): value
        }
    }
}

extension ElevenLabs.ClipAnimation.ExitEffect {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "none": .none
            case "fade": .fade
            case "float": .float
            case "gentle_float": .gentleFloat
            case "zoom_in": .zoomIn
            case "drop": .drop
            case "slide_left": .slideLeft
            case "slide_right": .slideRight
            case "slide_up": .slideUp
            case "slide_down": .slideDown
            case "pop": .pop
            case "bounce": .bounce
            case "spin": .spin
            case "slide_bounce": .slideBounce
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .none: "none"
        case .fade: "fade"
        case .float: "float"
        case .gentleFloat: "gentle_float"
        case .zoomIn: "zoom_in"
        case .drop: "drop"
        case .slideLeft: "slide_left"
        case .slideRight: "slide_right"
        case .slideUp: "slide_up"
        case .slideDown: "slide_down"
        case .pop: "pop"
        case .bounce: "bounce"
        case .spin: "spin"
        case .slideBounce: "slide_bounce"
        case .other(let value): value
        }
    }
}

extension ElevenLabs.ClipAnimation {
    public enum EnterEffect: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case none
        case fade
        case float
        case gentleFloat
        case zoomIn
        case drop
        case slideLeft
        case slideRight
        case slideUp
        case slideDown
        case pop
        case bounce
        case spin
        case slideBounce
        case other(String)
    }
}

extension ElevenLabs.ClipAnimation {
    public enum ExitEffect: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case none
        case fade
        case float
        case gentleFloat
        case zoomIn
        case drop
        case slideLeft
        case slideRight
        case slideUp
        case slideDown
        case pop
        case bounce
        case spin
        case slideBounce
        case other(String)
    }
}
