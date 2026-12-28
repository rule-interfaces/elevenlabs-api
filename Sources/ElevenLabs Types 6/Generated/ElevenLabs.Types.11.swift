public import ElevenLabs_Types_1
public import ElevenLabs_Types_2
public import ElevenLabs_Types_3
public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetAgentResponseModel: Hashable, Sendable, JSON.Coded {
        public var agentId: String
        public var name: String
        public var conversationConfig: ElevenLabs.ConversationalConfigAPIModelOutput
        public var metadata: ElevenLabs.AgentMetadataResponseModel
        public var platformSettings: ElevenLabs.AgentPlatformSettingsResponseModel?
        public var phoneNumbers: [ElevenLabs.GetAgentResponseModel.PhoneNumbers]?
        public var whatsappAccounts: [ElevenLabs.GetWhatsAppAccountResponse]?
        public var workflow: ElevenLabs.AgentWorkflowResponseModel?
        public var accessInfo: ElevenLabs.ResourceAccessInfo?
        public var tags: [String]?
        public var versionId: String?
        public var branchId: String?
        public var mainBranchId: String?
        public var procedures: [String: ElevenLabs.ProcedureRefResponseModel]?
        public var defaultHoldAudioUrl: String?

        @inline(never)
        public init(
            agentId: String,
            name: String,
            conversationConfig: ElevenLabs.ConversationalConfigAPIModelOutput,
            metadata: ElevenLabs.AgentMetadataResponseModel,
            platformSettings: ElevenLabs.AgentPlatformSettingsResponseModel? = nil,
            phoneNumbers: [ElevenLabs.GetAgentResponseModel.PhoneNumbers]? = nil,
            whatsappAccounts: [ElevenLabs.GetWhatsAppAccountResponse]? = nil,
            workflow: ElevenLabs.AgentWorkflowResponseModel? = nil,
            accessInfo: ElevenLabs.ResourceAccessInfo? = nil,
            tags: [String]? = nil,
            versionId: String? = nil,
            branchId: String? = nil,
            mainBranchId: String? = nil,
            procedures: [String: ElevenLabs.ProcedureRefResponseModel]? = nil,
            defaultHoldAudioUrl: String? = nil
        ) {
            self.agentId = agentId
            self.name = name
            self.conversationConfig = conversationConfig
            self.metadata = metadata
            self.platformSettings = platformSettings
            self.phoneNumbers = phoneNumbers
            self.whatsappAccounts = whatsappAccounts
            self.workflow = workflow
            self.accessInfo = accessInfo
            self.tags = tags
            self.versionId = versionId
            self.branchId = branchId
            self.mainBranchId = mainBranchId
            self.procedures = procedures
            self.defaultHoldAudioUrl = defaultHoldAudioUrl
        }
    }
}

extension ElevenLabs.GetAgentResponseModel.PhoneNumbers {
    public static var coder: ElevenLabs.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["provider"] == .string("sip_trunk") {
                    return .getPhoneNumberSipTrunkResponseModel(try ElevenLabs.GetPhoneNumberSIPTrunkResponseModel.coder.parse(json: json))
                }
                if json.isObject && json["provider"] == .string("twilio") { return .getPhoneNumberTwilioResponseModel(try ElevenLabs.GetPhoneNumberTwilioResponseModel.coder.parse(json: json)) }
                if json.isObject && json["provider"] == .string("exotel") { return .getPhoneNumberExotelResponseModel(try ElevenLabs.GetPhoneNumberExotelResponseModel.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .getPhoneNumberTwilioResponseModel(let value): try ElevenLabs.GetPhoneNumberTwilioResponseModel.coder.json(value)
                case .getPhoneNumberExotelResponseModel(let value): try ElevenLabs.GetPhoneNumberExotelResponseModel.coder.json(value)
                case .getPhoneNumberSipTrunkResponseModel(let value): try ElevenLabs.GetPhoneNumberSIPTrunkResponseModel.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension ElevenLabs.GetAgentResponseModel {
    public enum PhoneNumbers: Hashable, Sendable, JSON.Coded {
        indirect case getPhoneNumberTwilioResponseModel(ElevenLabs.GetPhoneNumberTwilioResponseModel)
        indirect case getPhoneNumberExotelResponseModel(ElevenLabs.GetPhoneNumberExotelResponseModel)
        indirect case getPhoneNumberSipTrunkResponseModel(ElevenLabs.GetPhoneNumberSIPTrunkResponseModel)
        case other(JSON)
    }
}
