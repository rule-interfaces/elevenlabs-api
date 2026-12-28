public import ElevenLabs_Types_1
public import ElevenLabs_Types_2
public import ElevenLabs_Types_4
public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct WidgetConfigOutput: Hashable, Sendable, JSON.Coded {
        public var variant: ElevenLabs.WidgetConfigOutput.Variant?
        public var placement: ElevenLabs.WidgetConfigOutput.Placement?
        public var expandable: ElevenLabs.WidgetConfigOutput.Expandable?
        public var avatar: ElevenLabs.WidgetConfigOutput.Avatar?
        public var feedbackMode: ElevenLabs.WidgetConfigOutput.FeedbackMode?
        public var endFeedback: ElevenLabs.WidgetEndFeedbackConfig?
        public var bgColor: String?
        public var textColor: String?
        public var btnColor: String?
        public var btnTextColor: String?
        public var borderColor: String?
        public var focusColor: String?
        public var borderRadius: Int64?
        public var btnRadius: Int64?
        public var actionText: String?
        public var startCallText: String?
        public var endCallText: String?
        public var expandText: String?
        public var listeningText: String?
        public var speakingText: String?
        public var shareablePageText: String?
        public var shareablePageShowTerms: Bool?
        public var termsText: String?
        public var termsHtml: String?
        public var termsKey: String?
        public var showAvatarWhenCollapsed: Bool?
        public var disableBanner: Bool?
        public var overrideLink: String?
        public var markdownLinkAllowedHosts: [ElevenLabs.AllowlistItem]?
        public var markdownLinkIncludeWww: Bool?
        public var markdownLinkAllowHttp: Bool?
        public var micMutingEnabled: Bool?
        public var transcriptEnabled: Bool?
        public var textInputEnabled: Bool?
        public var conversationModeToggleEnabled: Bool?
        public var defaultExpanded: Bool?
        public var alwaysExpanded: Bool?
        public var dismissible: Bool?
        public var startCollapsed: ElevenLabs.WidgetConfigOutput.StartCollapsed?
        public var showAgentStatus: Bool?
        public var showConversationId: Bool?
        public var stripAudioTags: Bool?
        public var syntaxHighlightTheme: ElevenLabs.WidgetConfigOutput.SyntaxHighlightTheme?
        public var textContents: ElevenLabs.WidgetTextContents?
        public var styles: ElevenLabs.WidgetStyles?
        public var showResizeButton: Bool?
        public var endConfirmationEnabled: Bool?
        public var mobileFullscreen: Bool?
        public var transcriptSpeechSyncEnabled: Bool?
        public var layout: ElevenLabs.WidgetConfigOutput.Layout?
        public var languageSelector: Bool?
        public var supportsTextOnly: Bool?
        public var customAvatarPath: String?
        public var languagePresets: [String: ElevenLabs.WidgetLanguagePreset]?

        @inline(never)
        public init(
            variant: ElevenLabs.WidgetConfigOutput.Variant? = nil,
            placement: ElevenLabs.WidgetConfigOutput.Placement? = nil,
            expandable: ElevenLabs.WidgetConfigOutput.Expandable? = nil,
            avatar: ElevenLabs.WidgetConfigOutput.Avatar? = nil,
            feedbackMode: ElevenLabs.WidgetConfigOutput.FeedbackMode? = nil,
            endFeedback: ElevenLabs.WidgetEndFeedbackConfig? = nil,
            bgColor: String? = nil,
            textColor: String? = nil,
            btnColor: String? = nil,
            btnTextColor: String? = nil,
            borderColor: String? = nil,
            focusColor: String? = nil,
            borderRadius: Int64? = nil,
            btnRadius: Int64? = nil,
            actionText: String? = nil,
            startCallText: String? = nil,
            endCallText: String? = nil,
            expandText: String? = nil,
            listeningText: String? = nil,
            speakingText: String? = nil,
            shareablePageText: String? = nil,
            shareablePageShowTerms: Bool? = nil,
            termsText: String? = nil,
            termsHtml: String? = nil,
            termsKey: String? = nil,
            showAvatarWhenCollapsed: Bool? = nil,
            disableBanner: Bool? = nil,
            overrideLink: String? = nil,
            markdownLinkAllowedHosts: [ElevenLabs.AllowlistItem]? = nil,
            markdownLinkIncludeWww: Bool? = nil,
            markdownLinkAllowHttp: Bool? = nil,
            micMutingEnabled: Bool? = nil,
            transcriptEnabled: Bool? = nil,
            textInputEnabled: Bool? = nil,
            conversationModeToggleEnabled: Bool? = nil,
            defaultExpanded: Bool? = nil,
            alwaysExpanded: Bool? = nil,
            dismissible: Bool? = nil,
            startCollapsed: ElevenLabs.WidgetConfigOutput.StartCollapsed? = nil,
            showAgentStatus: Bool? = nil,
            showConversationId: Bool? = nil,
            stripAudioTags: Bool? = nil,
            syntaxHighlightTheme: ElevenLabs.WidgetConfigOutput.SyntaxHighlightTheme? = nil,
            textContents: ElevenLabs.WidgetTextContents? = nil,
            styles: ElevenLabs.WidgetStyles? = nil,
            showResizeButton: Bool? = nil,
            endConfirmationEnabled: Bool? = nil,
            mobileFullscreen: Bool? = nil,
            transcriptSpeechSyncEnabled: Bool? = nil,
            layout: ElevenLabs.WidgetConfigOutput.Layout? = nil,
            languageSelector: Bool? = nil,
            supportsTextOnly: Bool? = nil,
            customAvatarPath: String? = nil,
            languagePresets: [String: ElevenLabs.WidgetLanguagePreset]? = nil
        ) {
            self.variant = variant
            self.placement = placement
            self.expandable = expandable
            self.avatar = avatar
            self.feedbackMode = feedbackMode
            self.endFeedback = endFeedback
            self.bgColor = bgColor
            self.textColor = textColor
            self.btnColor = btnColor
            self.btnTextColor = btnTextColor
            self.borderColor = borderColor
            self.focusColor = focusColor
            self.borderRadius = borderRadius
            self.btnRadius = btnRadius
            self.actionText = actionText
            self.startCallText = startCallText
            self.endCallText = endCallText
            self.expandText = expandText
            self.listeningText = listeningText
            self.speakingText = speakingText
            self.shareablePageText = shareablePageText
            self.shareablePageShowTerms = shareablePageShowTerms
            self.termsText = termsText
            self.termsHtml = termsHtml
            self.termsKey = termsKey
            self.showAvatarWhenCollapsed = showAvatarWhenCollapsed
            self.disableBanner = disableBanner
            self.overrideLink = overrideLink
            self.markdownLinkAllowedHosts = markdownLinkAllowedHosts
            self.markdownLinkIncludeWww = markdownLinkIncludeWww
            self.markdownLinkAllowHttp = markdownLinkAllowHttp
            self.micMutingEnabled = micMutingEnabled
            self.transcriptEnabled = transcriptEnabled
            self.textInputEnabled = textInputEnabled
            self.conversationModeToggleEnabled = conversationModeToggleEnabled
            self.defaultExpanded = defaultExpanded
            self.alwaysExpanded = alwaysExpanded
            self.dismissible = dismissible
            self.startCollapsed = startCollapsed
            self.showAgentStatus = showAgentStatus
            self.showConversationId = showConversationId
            self.stripAudioTags = stripAudioTags
            self.syntaxHighlightTheme = syntaxHighlightTheme
            self.textContents = textContents
            self.styles = styles
            self.showResizeButton = showResizeButton
            self.endConfirmationEnabled = endConfirmationEnabled
            self.mobileFullscreen = mobileFullscreen
            self.transcriptSpeechSyncEnabled = transcriptSpeechSyncEnabled
            self.layout = layout
            self.languageSelector = languageSelector
            self.supportsTextOnly = supportsTextOnly
            self.customAvatarPath = customAvatarPath
            self.languagePresets = languagePresets
        }
    }
}

extension ElevenLabs.WidgetConfigOutput.Variant {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "tiny": .tiny
            case "compact": .compact
            case "full": .full
            case "expandable": .expandable
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .tiny: "tiny"
        case .compact: "compact"
        case .full: "full"
        case .expandable: "expandable"
        case .other(let value): value
        }
    }
}

extension ElevenLabs.WidgetConfigOutput.Placement {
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

extension ElevenLabs.WidgetConfigOutput.Expandable {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "never": .never
            case "mobile": .mobile
            case "desktop": .desktop
            case "always": .always
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .never: "never"
        case .mobile: "mobile"
        case .desktop: "desktop"
        case .always: "always"
        case .other(let value): value
        }
    }
}

extension ElevenLabs.WidgetConfigOutput.Avatar {
    public static var coder: ElevenLabs.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["type"] == .string("orb") { return .orbAvatar(try ElevenLabs.OrbAvatar.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("url") { return .urlAvatar(try ElevenLabs.URLAvatar.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("image") { return .imageAvatar(try ElevenLabs.ImageAvatar.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .orbAvatar(let value): try ElevenLabs.OrbAvatar.coder.json(value)
                case .urlAvatar(let value): try ElevenLabs.URLAvatar.coder.json(value)
                case .imageAvatar(let value): try ElevenLabs.ImageAvatar.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension ElevenLabs.WidgetConfigOutput.FeedbackMode {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "none": .none
            case "during": .during
            case "end": .end
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .none: "none"
        case .during: "during"
        case .end: "end"
        case .other(let value): value
        }
    }
}

extension ElevenLabs.WidgetConfigOutput.StartCollapsed {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "never": .never
            case "mobile": .mobile
            case "always": .always
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .never: "never"
        case .mobile: "mobile"
        case .always: "always"
        case .other(let value): value
        }
    }
}

extension ElevenLabs.WidgetConfigOutput.SyntaxHighlightTheme {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "light": .light
            case "dark": .dark
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .light: "light"
        case .dark: "dark"
        case .other(let value): value
        }
    }
}

extension ElevenLabs.WidgetConfigOutput.Layout {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "default": .`default`
            case "side-panel": .sidePanel
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .`default`: "default"
        case .sidePanel: "side-panel"
        case .other(let value): value
        }
    }
}

extension ElevenLabs.WidgetConfigOutput {
    public enum Variant: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case tiny
        case compact
        case full
        case expandable
        case other(String)
    }
}

extension ElevenLabs.WidgetConfigOutput {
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

extension ElevenLabs.WidgetConfigOutput {
    public enum Expandable: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case never
        case mobile
        case desktop
        case always
        case other(String)
    }
}

extension ElevenLabs.WidgetConfigOutput {
    public enum Avatar: Hashable, Sendable, JSON.Coded {
        indirect case orbAvatar(ElevenLabs.OrbAvatar)
        indirect case urlAvatar(ElevenLabs.URLAvatar)
        indirect case imageAvatar(ElevenLabs.ImageAvatar)
        case other(JSON)
    }
}

extension ElevenLabs.WidgetConfigOutput {
    public enum FeedbackMode: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case none
        case during
        case end
        case other(String)
    }
}

extension ElevenLabs.WidgetConfigOutput {
    public enum StartCollapsed: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case never
        case mobile
        case always
        case other(String)
    }
}

extension ElevenLabs.WidgetConfigOutput {
    public enum SyntaxHighlightTheme: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case light
        case dark
        case other(String)
    }
}

extension ElevenLabs.WidgetConfigOutput {
    public enum Layout: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case `default`
        case sidePanel
        case other(String)
    }
}
