public import ElevenLabs_Types_1
public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct WelcomeEmailPreview: Hashable, Sendable, JSON.Coded {
        public var brandValues: [String: String]
        public var fromLine: String
        public var productName: String
        public var brandColor: String
        public var buttonTextColor: String
        public var logoUrl: String?

        public init(brandValues: [String: String], fromLine: String, productName: String, brandColor: String, buttonTextColor: String, logoUrl: String? = nil) {
            self.brandValues = brandValues
            self.fromLine = fromLine
            self.productName = productName
            self.brandColor = brandColor
            self.buttonTextColor = buttonTextColor
            self.logoUrl = logoUrl
        }
    }
}
