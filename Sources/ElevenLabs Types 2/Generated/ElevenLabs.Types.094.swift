public import ElevenLabs_Types_1
public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CaptionStyleModel: Hashable, Sendable, JSON.Coded {
        public var template: ElevenLabs.CaptionStyleTemplateModel?
        public var textFont: String?
        public var textScale: Double?
        public var textColor: String?
        public var textAlign: ElevenLabs.CaptionStyleModel.TextAlign?
        public var textStyle: ElevenLabs.CaptionStyleModel.TextStyle?
        public var textWeight: ElevenLabs.CaptionStyleModel.TextWeight?
        public var textTransform: ElevenLabs.CaptionStyleModel.TextTransform?
        public var textBlendMode: ElevenLabs.CaptionStyleModel.TextBlendMode?
        public var textShadow: ElevenLabs.StudioTextStyleShadowModel?
        public var textOutline: ElevenLabs.StudioTextStyleOutlineModel?
        public var backgroundEnabled: Bool?
        public var backgroundColor: String?
        public var backgroundOpacity: Double?
        public var backgroundBlur: Double?
        public var backgroundBorderRadius: Double?
        public var wordHighlightsEnabled: Bool?
        public var wordHighlightsColor: String?
        public var wordHighlightsBackgroundColor: String?
        public var wordHighlightsOpacity: Double?
        public var wordHighlightsBorderRadius: Double?
        public var wordHighlightsBlur: Double?
        public var sectionAnimation: ElevenLabs.CaptionStyleSectionAnimationModel?
        public var wordAnimation: ElevenLabs.CaptionStyleWordAnimationModel?
        public var characterAnimation: ElevenLabs.CaptionStyleCharacterAnimationModel?
        public var cursorEnabled: Bool?
        public var widthPct: Double?
        public var horizontalPlacement: ElevenLabs.CaptionStyleHorizontalPlacementModel?
        public var verticalPlacement: ElevenLabs.CaptionStyleVerticalPlacementModel?
        public var autoBreakEnabled: Bool?
        public var maxLinesPerSection: Int64?
        public var maxWordsPerLine: Int64?

        @inline(never)
        public init(
            template: ElevenLabs.CaptionStyleTemplateModel? = nil,
            textFont: String? = nil,
            textScale: Double? = nil,
            textColor: String? = nil,
            textAlign: ElevenLabs.CaptionStyleModel.TextAlign? = nil,
            textStyle: ElevenLabs.CaptionStyleModel.TextStyle? = nil,
            textWeight: ElevenLabs.CaptionStyleModel.TextWeight? = nil,
            textTransform: ElevenLabs.CaptionStyleModel.TextTransform? = nil,
            textBlendMode: ElevenLabs.CaptionStyleModel.TextBlendMode? = nil,
            textShadow: ElevenLabs.StudioTextStyleShadowModel? = nil,
            textOutline: ElevenLabs.StudioTextStyleOutlineModel? = nil,
            backgroundEnabled: Bool? = nil,
            backgroundColor: String? = nil,
            backgroundOpacity: Double? = nil,
            backgroundBlur: Double? = nil,
            backgroundBorderRadius: Double? = nil,
            wordHighlightsEnabled: Bool? = nil,
            wordHighlightsColor: String? = nil,
            wordHighlightsBackgroundColor: String? = nil,
            wordHighlightsOpacity: Double? = nil,
            wordHighlightsBorderRadius: Double? = nil,
            wordHighlightsBlur: Double? = nil,
            sectionAnimation: ElevenLabs.CaptionStyleSectionAnimationModel? = nil,
            wordAnimation: ElevenLabs.CaptionStyleWordAnimationModel? = nil,
            characterAnimation: ElevenLabs.CaptionStyleCharacterAnimationModel? = nil,
            cursorEnabled: Bool? = nil,
            widthPct: Double? = nil,
            horizontalPlacement: ElevenLabs.CaptionStyleHorizontalPlacementModel? = nil,
            verticalPlacement: ElevenLabs.CaptionStyleVerticalPlacementModel? = nil,
            autoBreakEnabled: Bool? = nil,
            maxLinesPerSection: Int64? = nil,
            maxWordsPerLine: Int64? = nil
        ) {
            self.template = template
            self.textFont = textFont
            self.textScale = textScale
            self.textColor = textColor
            self.textAlign = textAlign
            self.textStyle = textStyle
            self.textWeight = textWeight
            self.textTransform = textTransform
            self.textBlendMode = textBlendMode
            self.textShadow = textShadow
            self.textOutline = textOutline
            self.backgroundEnabled = backgroundEnabled
            self.backgroundColor = backgroundColor
            self.backgroundOpacity = backgroundOpacity
            self.backgroundBlur = backgroundBlur
            self.backgroundBorderRadius = backgroundBorderRadius
            self.wordHighlightsEnabled = wordHighlightsEnabled
            self.wordHighlightsColor = wordHighlightsColor
            self.wordHighlightsBackgroundColor = wordHighlightsBackgroundColor
            self.wordHighlightsOpacity = wordHighlightsOpacity
            self.wordHighlightsBorderRadius = wordHighlightsBorderRadius
            self.wordHighlightsBlur = wordHighlightsBlur
            self.sectionAnimation = sectionAnimation
            self.wordAnimation = wordAnimation
            self.characterAnimation = characterAnimation
            self.cursorEnabled = cursorEnabled
            self.widthPct = widthPct
            self.horizontalPlacement = horizontalPlacement
            self.verticalPlacement = verticalPlacement
            self.autoBreakEnabled = autoBreakEnabled
            self.maxLinesPerSection = maxLinesPerSection
            self.maxWordsPerLine = maxWordsPerLine
        }
    }
}

extension ElevenLabs.CaptionStyleModel.TextAlign {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "start": .start
            case "center": .center
            case "end": .end
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .start: "start"
        case .center: "center"
        case .end: "end"
        case .other(let value): value
        }
    }
}

extension ElevenLabs.CaptionStyleModel.TextStyle {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "normal": .normal
            case "italic": .italic
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .normal: "normal"
        case .italic: "italic"
        case .other(let value): value
        }
    }
}

extension ElevenLabs.CaptionStyleModel.TextWeight {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "normal": .normal
            case "bold": .bold
            case "900": ._900
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .normal: "normal"
        case .bold: "bold"
        case ._900: "900"
        case .other(let value): value
        }
    }
}

extension ElevenLabs.CaptionStyleModel.TextTransform {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "none": .none
            case "uppercase": .uppercase
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .none: "none"
        case .uppercase: "uppercase"
        case .other(let value): value
        }
    }
}

extension ElevenLabs.CaptionStyleModel.TextBlendMode {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "normal": .normal
            case "difference": .difference
            case "multiply": .multiply
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .normal: "normal"
        case .difference: "difference"
        case .multiply: "multiply"
        case .other(let value): value
        }
    }
}

extension ElevenLabs.CaptionStyleModel {
    public enum TextAlign: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case start
        case center
        case end
        case other(String)
    }
}

extension ElevenLabs.CaptionStyleModel {
    public enum TextStyle: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case normal
        case italic
        case other(String)
    }
}

extension ElevenLabs.CaptionStyleModel {
    public enum TextWeight: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case normal
        case bold
        case _900
        case other(String)
    }
}

extension ElevenLabs.CaptionStyleModel {
    public enum TextTransform: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case none
        case uppercase
        case other(String)
    }
}

extension ElevenLabs.CaptionStyleModel {
    public enum TextBlendMode: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case normal
        case difference
        case multiply
        case other(String)
    }
}
