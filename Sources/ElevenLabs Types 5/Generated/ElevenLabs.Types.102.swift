public import ElevenLabs_Types_1
public import ElevenLabs_Types_2
public import ElevenLabs_Types_4
public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct WidgetConfigResponseModel: Hashable, Sendable, JSON.Coded {
        public var language: String
        public var variant: ElevenLabs.WidgetConfigResponseModel.Variant?
        public var placement: ElevenLabs.WidgetConfigResponseModel.Placement?
        public var expandable: ElevenLabs.WidgetConfigResponseModel.Expandable?
        public var avatar: ElevenLabs.WidgetConfigResponseModel.Avatar?
        public var feedbackMode: ElevenLabs.WidgetConfigResponseModel.FeedbackMode?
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
        public var startCollapsed: ElevenLabs.WidgetConfigResponseModel.StartCollapsed?
        public var showAgentStatus: Bool?
        public var showConversationId: Bool?
        public var stripAudioTags: Bool?
        public var syntaxHighlightTheme: ElevenLabs.WidgetConfigResponseModel.SyntaxHighlightTheme?
        public var textContents: ElevenLabs.WidgetTextContents?
        public var styles: ElevenLabs.WidgetStyles?
        public var showResizeButton: Bool?
        public var endConfirmationEnabled: Bool?
        public var mobileFullscreen: Bool?
        public var transcriptSpeechSyncEnabled: Bool?
        public var layout: ElevenLabs.WidgetConfigResponseModel.Layout?
        public var supportedLanguageOverrides: [String]?
        public var languagePresets: [String: ElevenLabs.WidgetLanguagePresetResponse]?
        public var textOnly: Bool?
        public var supportsTextOnly: Bool?
        public var firstMessage: String?
        public var useRtc: Bool?
        public var fileInputConfig: ElevenLabs.FileInputConfig?

        @inline(never)
        public init(
            language: String,
            variant: ElevenLabs.WidgetConfigResponseModel.Variant? = nil,
            placement: ElevenLabs.WidgetConfigResponseModel.Placement? = nil,
            expandable: ElevenLabs.WidgetConfigResponseModel.Expandable? = nil,
            avatar: ElevenLabs.WidgetConfigResponseModel.Avatar? = nil,
            feedbackMode: ElevenLabs.WidgetConfigResponseModel.FeedbackMode? = nil,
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
            startCollapsed: ElevenLabs.WidgetConfigResponseModel.StartCollapsed? = nil,
            showAgentStatus: Bool? = nil,
            showConversationId: Bool? = nil,
            stripAudioTags: Bool? = nil,
            syntaxHighlightTheme: ElevenLabs.WidgetConfigResponseModel.SyntaxHighlightTheme? = nil,
            textContents: ElevenLabs.WidgetTextContents? = nil,
            styles: ElevenLabs.WidgetStyles? = nil,
            showResizeButton: Bool? = nil,
            endConfirmationEnabled: Bool? = nil,
            mobileFullscreen: Bool? = nil,
            transcriptSpeechSyncEnabled: Bool? = nil,
            layout: ElevenLabs.WidgetConfigResponseModel.Layout? = nil,
            supportedLanguageOverrides: [String]? = nil,
            languagePresets: [String: ElevenLabs.WidgetLanguagePresetResponse]? = nil,
            textOnly: Bool? = nil,
            supportsTextOnly: Bool? = nil,
            firstMessage: String? = nil,
            useRtc: Bool? = nil,
            fileInputConfig: ElevenLabs.FileInputConfig? = nil
        ) {
            self.language = language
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
            self.supportedLanguageOverrides = supportedLanguageOverrides
            self.languagePresets = languagePresets
            self.textOnly = textOnly
            self.supportsTextOnly = supportsTextOnly
            self.firstMessage = firstMessage
            self.useRtc = useRtc
            self.fileInputConfig = fileInputConfig
        }
    }
}

extension ElevenLabs.WidgetConfigResponseModel.Variant {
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

extension ElevenLabs.WidgetConfigResponseModel.Placement {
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

extension ElevenLabs.WidgetConfigResponseModel.Expandable {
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

extension ElevenLabs.WidgetConfigResponseModel.Avatar {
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

extension ElevenLabs.WidgetConfigResponseModel.FeedbackMode {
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

extension ElevenLabs.WidgetConfigResponseModel.StartCollapsed {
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

extension ElevenLabs.WidgetConfigResponseModel.SyntaxHighlightTheme {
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

extension ElevenLabs.WidgetConfigResponseModel.Layout {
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

extension ElevenLabs.WidgetConfigResponseModel {
    public enum Variant: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case tiny
        case compact
        case full
        case expandable
        case other(String)
    }
}

extension ElevenLabs.WidgetConfigResponseModel {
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

extension ElevenLabs.WidgetConfigResponseModel {
    public enum Expandable: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case never
        case mobile
        case desktop
        case always
        case other(String)
    }
}

extension ElevenLabs.WidgetConfigResponseModel {
    public enum Avatar: Hashable, Sendable, JSON.Coded {
        indirect case orbAvatar(ElevenLabs.OrbAvatar)
        indirect case urlAvatar(ElevenLabs.URLAvatar)
        indirect case imageAvatar(ElevenLabs.ImageAvatar)
        case other(JSON)
    }
}

extension ElevenLabs.WidgetConfigResponseModel {
    public enum FeedbackMode: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case none
        case during
        case end
        case other(String)
    }
}

extension ElevenLabs.WidgetConfigResponseModel {
    public enum StartCollapsed: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case never
        case mobile
        case always
        case other(String)
    }
}

extension ElevenLabs.WidgetConfigResponseModel {
    public enum SyntaxHighlightTheme: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case light
        case dark
        case other(String)
    }
}

extension ElevenLabs.WidgetConfigResponseModel {
    public enum Layout: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case `default`
        case sidePanel
        case other(String)
    }
}
