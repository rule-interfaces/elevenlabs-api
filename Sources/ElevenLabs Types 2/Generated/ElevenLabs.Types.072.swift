import Coder_Macros
public import ElevenLabs_Types_1
public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ReceptionWidgetAppearance: Hashable, Sendable, JSON.Coded {
        @Named("orb_color_1")
        public var orbColor1: String
        @Named("orb_color_2")
        public var orbColor2: String
        public var variant: ElevenLabs.ReceptionWidgetAppearance.Variant
        public var placement: ElevenLabs.ReceptionWidgetAppearance.Placement
        public var dismissible: Bool
        public var mainLabel: String?
        public var startCall: String?

        public init(
            orbColor1: String,
            orbColor2: String,
            variant: ElevenLabs.ReceptionWidgetAppearance.Variant,
            placement: ElevenLabs.ReceptionWidgetAppearance.Placement,
            dismissible: Bool,
            mainLabel: String? = nil,
            startCall: String? = nil
        ) {
            self.orbColor1 = orbColor1
            self.orbColor2 = orbColor2
            self.variant = variant
            self.placement = placement
            self.dismissible = dismissible
            self.mainLabel = mainLabel
            self.startCall = startCall
        }
    }
}

extension ElevenLabs.ReceptionWidgetAppearance.Variant {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "tiny": .tiny
            case "compact": .compact
            case "full": .full
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .tiny: "tiny"
        case .compact: "compact"
        case .full: "full"
        case .other(let value): value
        }
    }
}

extension ElevenLabs.ReceptionWidgetAppearance.Placement {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "top-left": .topLeft
            case "top": .top
            case "top-right": .topRight
            case "bottom-left": .bottomLeft
            case "bottom": .bottom
            case "bottom-right": .bottomRight
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .topLeft: "top-left"
        case .top: "top"
        case .topRight: "top-right"
        case .bottomLeft: "bottom-left"
        case .bottom: "bottom"
        case .bottomRight: "bottom-right"
        case .other(let value): value
        }
    }
}

extension ElevenLabs.ReceptionWidgetAppearance {
    public enum Variant: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case tiny
        case compact
        case full
        case other(String)
    }
}

extension ElevenLabs.ReceptionWidgetAppearance {
    public enum Placement: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case topLeft
        case top
        case topRight
        case bottomLeft
        case bottom
        case bottomRight
        case other(String)
    }
}
