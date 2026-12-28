public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CaptionStyleVerticalPlacementModel: Hashable, Sendable, JSON.Coded {
        public var align: ElevenLabs.CaptionStyleVerticalPlacementModel.Align
        public var translatePct: Double

        public init(align: ElevenLabs.CaptionStyleVerticalPlacementModel.Align, translatePct: Double) {
            self.align = align
            self.translatePct = translatePct
        }
    }
}

extension ElevenLabs.CaptionStyleVerticalPlacementModel.Align {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "top": .top
            case "center": .center
            case "bottom": .bottom
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .top: "top"
        case .center: "center"
        case .bottom: "bottom"
        case .other(let value): value
        }
    }
}

extension ElevenLabs.CaptionStyleVerticalPlacementModel {
    public enum Align: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case top
        case center
        case bottom
        case other(String)
    }
}
