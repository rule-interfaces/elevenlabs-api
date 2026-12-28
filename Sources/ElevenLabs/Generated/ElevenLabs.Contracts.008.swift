public import ElevenLabs_Calls_1
import ElevenLabs_Contracts_2
import ElevenLabs_Contracts_6
public import ElevenLabs_Types
public import ElevenLabs_Types_1
public import ElevenLabs_Types_5
public import ElevenLabs_Types_6

extension ElevenLabs.Path.V1.Convai.BatchCalling {
    public struct Submit: Sendable {
        package let contract: ElevenLabsContracts.API
    }
}

extension ElevenLabs.Path.V1.Convai.BatchCalling {
    public var submit: ElevenLabs.Path.V1.Convai.BatchCalling.Submit { .init(contract: contract) }
}

extension ElevenLabs.Path.V1.Convai.BatchCalling.Submit {
    public func create(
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
    ) async throws(ElevenLabs.Failure) -> ElevenLabs.BatchCallResponse {
        try await self.contract.v1.convai.batchCalling.submit.create(
            ElevenLabsContracts2.V1.Convai.BatchCalling.Submit.Request.Create(
                callName: callName,
                agentId: agentId,
                recipients: recipients,
                scheduledTimeUnix: scheduledTimeUnix,
                agentPhoneNumberId: agentPhoneNumberId,
                whatsappParams: whatsappParams,
                timezone: timezone,
                branchId: branchId,
                environment: environment,
                telephonyCallConfig: telephonyCallConfig,
                targetConcurrencyLimit: targetConcurrencyLimit
            )
        )
    }
}
