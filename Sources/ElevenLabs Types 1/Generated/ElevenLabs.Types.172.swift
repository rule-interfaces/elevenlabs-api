public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CaptionStyleSectionAnimationModel: Hashable, Sendable, JSON.Coded {
        public var enterType: ElevenLabs.CaptionStyleSectionAnimationModel.EnterType
        public var exitType: ElevenLabs.CaptionStyleSectionAnimationModel.ExitType

        public init(enterType: ElevenLabs.CaptionStyleSectionAnimationModel.EnterType, exitType: ElevenLabs.CaptionStyleSectionAnimationModel.ExitType) {
            self.enterType = enterType
            self.exitType = exitType
        }
    }
}

extension ElevenLabs.CaptionStyleSectionAnimationModel.EnterType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "none": .none
            case "fade": .fade
            case "scale": .scale
            case "pop": .pop
            case "slide_up": .slideUp
            case "slide_down": .slideDown
            case "slam": .slam
            case "scale_down": .scaleDown
            case "slide_in": .slideIn
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .none: "none"
        case .fade: "fade"
        case .scale: "scale"
        case .pop: "pop"
        case .slideUp: "slide_up"
        case .slideDown: "slide_down"
        case .slam: "slam"
        case .scaleDown: "scale_down"
        case .slideIn: "slide_in"
        case .other(let value): value
        }
    }
}

extension ElevenLabs.CaptionStyleSectionAnimationModel.ExitType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "none": .none
            case "fade": .fade
            case "scale": .scale
            case "pop": .pop
            case "slide_up": .slideUp
            case "slide_down": .slideDown
            case "slam": .slam
            case "scale_down": .scaleDown
            case "slide_in": .slideIn
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .none: "none"
        case .fade: "fade"
        case .scale: "scale"
        case .pop: "pop"
        case .slideUp: "slide_up"
        case .slideDown: "slide_down"
        case .slam: "slam"
        case .scaleDown: "scale_down"
        case .slideIn: "slide_in"
        case .other(let value): value
        }
    }
}

extension ElevenLabs.CaptionStyleSectionAnimationModel {
    public enum EnterType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case none
        case fade
        case scale
        case pop
        case slideUp
        case slideDown
        case slam
        case scaleDown
        case slideIn
        case other(String)
    }
}

extension ElevenLabs.CaptionStyleSectionAnimationModel {
    public enum ExitType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case none
        case fade
        case scale
        case pop
        case slideUp
        case slideDown
        case slam
        case scaleDown
        case slideIn
        case other(String)
    }
}
