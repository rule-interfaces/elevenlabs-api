public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CaptionStyleCharacterAnimationModel: Hashable, Sendable, JSON.Coded {
        public var enterType: ElevenLabs.CaptionStyleCharacterAnimationModel.EnterType
        public var exitType: ElevenLabs.CaptionStyleCharacterAnimationModel.ExitType

        public init(enterType: ElevenLabs.CaptionStyleCharacterAnimationModel.EnterType, exitType: ElevenLabs.CaptionStyleCharacterAnimationModel.ExitType) {
            self.enterType = enterType
            self.exitType = exitType
        }
    }
}

extension ElevenLabs.CaptionStyleCharacterAnimationModel.EnterType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "none": .none
            case "fade": .fade
            case "typewriter": .typewriter
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .none: "none"
        case .fade: "fade"
        case .typewriter: "typewriter"
        case .other(let value): value
        }
    }
}

extension ElevenLabs.CaptionStyleCharacterAnimationModel.ExitType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "none": .none
            case "fade": .fade
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .none: "none"
        case .fade: "fade"
        case .other(let value): value
        }
    }
}

extension ElevenLabs.CaptionStyleCharacterAnimationModel {
    public enum EnterType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case none
        case fade
        case typewriter
        case other(String)
    }
}

extension ElevenLabs.CaptionStyleCharacterAnimationModel {
    public enum ExitType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case none
        case fade
        case other(String)
    }
}
