public import ElevenLabs_Types_1
public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct WhatsAppOpeningMessage: Hashable, Sendable, JSON.Coded {
        public var templateName: String
        public var sentAtUnix: Int64
        public var wamid: String?
        public var deliveredAtUnix: Int64?
        public var readAtUnix: Int64?
        public var repliedAtUnix: Int64?
        public var failedAtUnix: Int64?
        public var errorCode: String?
        public var pricingCategory: String?
        public var billable: Bool?

        public init(
            templateName: String,
            sentAtUnix: Int64,
            wamid: String? = nil,
            deliveredAtUnix: Int64? = nil,
            readAtUnix: Int64? = nil,
            repliedAtUnix: Int64? = nil,
            failedAtUnix: Int64? = nil,
            errorCode: String? = nil,
            pricingCategory: String? = nil,
            billable: Bool? = nil
        ) {
            self.templateName = templateName
            self.sentAtUnix = sentAtUnix
            self.wamid = wamid
            self.deliveredAtUnix = deliveredAtUnix
            self.readAtUnix = readAtUnix
            self.repliedAtUnix = repliedAtUnix
            self.failedAtUnix = failedAtUnix
            self.errorCode = errorCode
            self.pricingCategory = pricingCategory
            self.billable = billable
        }
    }
}
