import Coder_Macros
public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Icon: Hashable, Sendable, JSON.Coded {
        public var src: String
        @Named("mimeType")
        public var mimeType: String?
        public var sizes: [String]?
        public var theme: ElevenLabs.Icon.Theme?

        public init(src: String, mimeType: String? = nil, sizes: [String]? = nil, theme: ElevenLabs.Icon.Theme? = nil) {
            self.src = src
            self.mimeType = mimeType
            self.sizes = sizes
            self.theme = theme
        }
    }
}

extension ElevenLabs.Icon.Theme {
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

extension ElevenLabs.Icon {
    public enum Theme: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case light
        case dark
        case other(String)
    }
}
