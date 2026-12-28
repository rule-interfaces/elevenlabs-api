public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CaptionStyleHorizontalPlacementModel: Hashable, Sendable, JSON.Coded {
        public var align: ElevenLabs.CaptionStyleHorizontalPlacementModel.Align
        public var translatePct: Double

        public init(align: ElevenLabs.CaptionStyleHorizontalPlacementModel.Align, translatePct: Double) {
            self.align = align
            self.translatePct = translatePct
        }
    }
}

extension ElevenLabs.CaptionStyleHorizontalPlacementModel.Align {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "left": .left
            case "center": .center
            case "right": .right
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .left: "left"
        case .center: "center"
        case .right: "right"
        case .other(let value): value
        }
    }
}

extension ElevenLabs.CaptionStyleHorizontalPlacementModel {
    public enum Align: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case left
        case center
        case right
        case other(String)
    }
}
