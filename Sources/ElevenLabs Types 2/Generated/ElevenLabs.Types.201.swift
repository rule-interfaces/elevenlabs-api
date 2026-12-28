public import ElevenLabs_Types_1
public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct WidgetStyles: Hashable, Sendable, JSON.Coded {
        public var base: String?
        public var baseHover: String?
        public var baseActive: String?
        public var baseBorder: String?
        public var baseSubtle: String?
        public var basePrimary: String?
        public var baseError: String?
        public var accent: String?
        public var accentHover: String?
        public var accentActive: String?
        public var accentBorder: String?
        public var accentSubtle: String?
        public var accentPrimary: String?
        public var launcherBase: String?
        public var launcherBaseHover: String?
        public var launcherBaseActive: String?
        public var launcherBaseBorder: String?
        public var launcherBaseSubtle: String?
        public var launcherBasePrimary: String?
        public var launcherAccent: String?
        public var launcherAccentHover: String?
        public var launcherAccentActive: String?
        public var launcherAccentPrimary: String?
        public var overlayPadding: Double?
        public var buttonRadius: Double?
        public var inputRadius: Double?
        public var bubbleRadius: Double?
        public var sheetRadius: Double?
        public var compactSheetRadius: Double?
        public var dropdownSheetRadius: Double?

        public init(
            base: String? = nil,
            baseHover: String? = nil,
            baseActive: String? = nil,
            baseBorder: String? = nil,
            baseSubtle: String? = nil,
            basePrimary: String? = nil,
            baseError: String? = nil,
            accent: String? = nil,
            accentHover: String? = nil,
            accentActive: String? = nil,
            accentBorder: String? = nil,
            accentSubtle: String? = nil,
            accentPrimary: String? = nil,
            launcherBase: String? = nil,
            launcherBaseHover: String? = nil,
            launcherBaseActive: String? = nil,
            launcherBaseBorder: String? = nil,
            launcherBaseSubtle: String? = nil,
            launcherBasePrimary: String? = nil,
            launcherAccent: String? = nil,
            launcherAccentHover: String? = nil,
            launcherAccentActive: String? = nil,
            launcherAccentPrimary: String? = nil,
            overlayPadding: Double? = nil,
            buttonRadius: Double? = nil,
            inputRadius: Double? = nil,
            bubbleRadius: Double? = nil,
            sheetRadius: Double? = nil,
            compactSheetRadius: Double? = nil,
            dropdownSheetRadius: Double? = nil
        ) {
            self.base = base
            self.baseHover = baseHover
            self.baseActive = baseActive
            self.baseBorder = baseBorder
            self.baseSubtle = baseSubtle
            self.basePrimary = basePrimary
            self.baseError = baseError
            self.accent = accent
            self.accentHover = accentHover
            self.accentActive = accentActive
            self.accentBorder = accentBorder
            self.accentSubtle = accentSubtle
            self.accentPrimary = accentPrimary
            self.launcherBase = launcherBase
            self.launcherBaseHover = launcherBaseHover
            self.launcherBaseActive = launcherBaseActive
            self.launcherBaseBorder = launcherBaseBorder
            self.launcherBaseSubtle = launcherBaseSubtle
            self.launcherBasePrimary = launcherBasePrimary
            self.launcherAccent = launcherAccent
            self.launcherAccentHover = launcherAccentHover
            self.launcherAccentActive = launcherAccentActive
            self.launcherAccentPrimary = launcherAccentPrimary
            self.overlayPadding = overlayPadding
            self.buttonRadius = buttonRadius
            self.inputRadius = inputRadius
            self.bubbleRadius = bubbleRadius
            self.sheetRadius = sheetRadius
            self.compactSheetRadius = compactSheetRadius
            self.dropdownSheetRadius = dropdownSheetRadius
        }
    }
}
