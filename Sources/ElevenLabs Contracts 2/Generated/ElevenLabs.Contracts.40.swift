public import ElevenLabs_Types
public import ElevenLabs_Types_1
public import ElevenLabs_Types_5
public import ElevenLabs_Types_6
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension ElevenLabsContracts2.V1.Convai.BatchCalling {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Submit: Submit.Interface, Sendable {
        public protocol Interface {
            func create(_ request: ElevenLabsContracts2.V1.Convai.BatchCalling.Submit.Request.Create) async throws(ElevenLabs.Failure) -> ElevenLabs.BatchCallResponse
        }
    }
}

extension ElevenLabsContracts2.V1.Convai.BatchCalling.Submit: HTTP.Interface {}

extension ElevenLabsContracts2.V1.Convai.BatchCalling.Submit.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/convai/batch-calling/submit"
        HTTP.Body.json(ElevenLabsContracts2.V1.Convai.BatchCalling.Submit.Request.Create.self)
    }
}

extension ElevenLabsContracts2.V1.Convai.BatchCalling.Submit {
    public enum Request {}
}

extension ElevenLabsContracts2.V1.Convai.BatchCalling.Submit.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var callName: String
        public var agentId: String
        public var recipients: [ElevenLabs.OutboundCallRecipient]
        public var scheduledTimeUnix: Int64?
        public var agentPhoneNumberId: String?
        public var whatsappParams: ElevenLabs.BatchCallWhatsAppParams?
        public var timezone: String?
        public var branchId: String?
        public var environment: String?
        public var telephonyCallConfig: ElevenLabs.TelephonyCallConfigInput?
        public var targetConcurrencyLimit: Int64?

        public init(
            callName: String,
            agentId: String,
            recipients: [ElevenLabs.OutboundCallRecipient],
            scheduledTimeUnix: Int64? = nil,
            agentPhoneNumberId: String? = nil,
            whatsappParams: ElevenLabs.BatchCallWhatsAppParams? = nil,
            timezone: String? = nil,
            branchId: String? = nil,
            environment: String? = nil,
            telephonyCallConfig: ElevenLabs.TelephonyCallConfigInput? = nil,
            targetConcurrencyLimit: Int64? = nil
        ) {
            self.callName = callName
            self.agentId = agentId
            self.recipients = recipients
            self.scheduledTimeUnix = scheduledTimeUnix
            self.agentPhoneNumberId = agentPhoneNumberId
            self.whatsappParams = whatsappParams
            self.timezone = timezone
            self.branchId = branchId
            self.environment = environment
            self.telephonyCallConfig = telephonyCallConfig
            self.targetConcurrencyLimit = targetConcurrencyLimit
        }
    }
}
