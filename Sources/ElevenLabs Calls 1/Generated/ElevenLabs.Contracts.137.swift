public import ElevenLabs_Contracts_4
public import ElevenLabs_Types_3
public import HTTP
public import HTTP_Router
public import HTTP_Router_Multipart
public import HTTP_Router_Reply

extension ElevenLabs.Path.V1 {
    public struct SpeechToText: Sendable {
        package let contract: ElevenLabsContracts.API
    }
}

extension ElevenLabs.Path.V1 {
    public var speechToText: ElevenLabs.Path.V1.SpeechToText { .init(contract: contract) }
}

extension ElevenLabs.Path.V1.SpeechToText {
    public func create(
        modelId: String,
        token: String? = nil,
        enableLogging: Bool? = nil,
        file: HTTP.Body.Multipart.File? = nil,
        languageCode: String? = nil,
        secondaryLanguageCodes: [String]? = nil,
        numbersFormat: ElevenLabsContracts4.V1.SpeechToText.Request.Create.Values.NumbersFormat? = nil,
        transcriptEdit: String? = nil,
        tagAudioEvents: Bool? = nil,
        numSpeakers: Int64? = nil,
        timestampsGranularity: ElevenLabsContracts4.V1.SpeechToText.Request.Create.Values.TimestampsGranularity? = nil,
        diarize: Bool? = nil,
        diarizationThreshold: Double? = nil,
        additionalFormats: ElevenLabs.Encoded<[ElevenLabs.ExportOptions]>? = nil,
        fileFormat: ElevenLabsContracts4.V1.SpeechToText.Request.Create.Values.FileFormat? = nil,
        cloudStorageUrl: String? = nil,
        sourceUrl: String? = nil,
        webhook: Bool? = nil,
        webhookId: String? = nil,
        temperature: Double? = nil,
        seed: Int64? = nil,
        useMultiChannel: Bool? = nil,
        multichannelOutputStyle: ElevenLabsContracts4.V1.SpeechToText.Request.Create.Values.MultichannelOutputStyle? = nil,
        webhookMetadata: ElevenLabsContracts4.V1.SpeechToText.Request.Create.Values.WebhookMetadata? = nil,
        entityDetection: ElevenLabsContracts4.V1.SpeechToText.Request.Create.Values.EntityDetection? = nil,
        noVerbatim: Bool? = nil,
        useSpeakerLibrary: Bool? = nil,
        detectSpeakerRoles: Bool? = nil,
        inferSpeakerNames: Bool? = nil,
        entityRedaction: ElevenLabsContracts4.V1.SpeechToText.Request.Create.Values.EntityRedaction? = nil,
        entityRedactionMode: String? = nil,
        keyterms: [String]? = nil
    ) async throws(ElevenLabs.Failure) -> ElevenLabsContracts4.V1.SpeechToText.Reply.CreateReply {
        try await self.contract.v1.speechToText.create(
            ElevenLabsContracts4.V1.SpeechToText.Request.CreateQuery(token: token, enableLogging: enableLogging),
            ElevenLabsContracts4.V1.SpeechToText.Request.Create(
                modelId: modelId,
                file: file,
                languageCode: languageCode,
                secondaryLanguageCodes: secondaryLanguageCodes,
                numbersFormat: numbersFormat,
                transcriptEdit: transcriptEdit,
                tagAudioEvents: tagAudioEvents,
                numSpeakers: numSpeakers,
                timestampsGranularity: timestampsGranularity,
                diarize: diarize,
                diarizationThreshold: diarizationThreshold,
                additionalFormats: additionalFormats,
                fileFormat: fileFormat,
                cloudStorageUrl: cloudStorageUrl,
                sourceUrl: sourceUrl,
                webhook: webhook,
                webhookId: webhookId,
                temperature: temperature,
                seed: seed,
                useMultiChannel: useMultiChannel,
                multichannelOutputStyle: multichannelOutputStyle,
                webhookMetadata: webhookMetadata,
                entityDetection: entityDetection,
                noVerbatim: noVerbatim,
                useSpeakerLibrary: useSpeakerLibrary,
                detectSpeakerRoles: detectSpeakerRoles,
                inferSpeakerNames: inferSpeakerNames,
                entityRedaction: entityRedaction,
                entityRedactionMode: entityRedactionMode,
                keyterms: keyterms
            )
        ).body
    }

    public func createReply(
        modelId: String,
        token: String? = nil,
        enableLogging: Bool? = nil,
        file: HTTP.Body.Multipart.File? = nil,
        languageCode: String? = nil,
        secondaryLanguageCodes: [String]? = nil,
        numbersFormat: ElevenLabsContracts4.V1.SpeechToText.Request.Create.Values.NumbersFormat? = nil,
        transcriptEdit: String? = nil,
        tagAudioEvents: Bool? = nil,
        numSpeakers: Int64? = nil,
        timestampsGranularity: ElevenLabsContracts4.V1.SpeechToText.Request.Create.Values.TimestampsGranularity? = nil,
        diarize: Bool? = nil,
        diarizationThreshold: Double? = nil,
        additionalFormats: ElevenLabs.Encoded<[ElevenLabs.ExportOptions]>? = nil,
        fileFormat: ElevenLabsContracts4.V1.SpeechToText.Request.Create.Values.FileFormat? = nil,
        cloudStorageUrl: String? = nil,
        sourceUrl: String? = nil,
        webhook: Bool? = nil,
        webhookId: String? = nil,
        temperature: Double? = nil,
        seed: Int64? = nil,
        useMultiChannel: Bool? = nil,
        multichannelOutputStyle: ElevenLabsContracts4.V1.SpeechToText.Request.Create.Values.MultichannelOutputStyle? = nil,
        webhookMetadata: ElevenLabsContracts4.V1.SpeechToText.Request.Create.Values.WebhookMetadata? = nil,
        entityDetection: ElevenLabsContracts4.V1.SpeechToText.Request.Create.Values.EntityDetection? = nil,
        noVerbatim: Bool? = nil,
        useSpeakerLibrary: Bool? = nil,
        detectSpeakerRoles: Bool? = nil,
        inferSpeakerNames: Bool? = nil,
        entityRedaction: ElevenLabsContracts4.V1.SpeechToText.Request.Create.Values.EntityRedaction? = nil,
        entityRedactionMode: String? = nil,
        keyterms: [String]? = nil
    ) async throws(ElevenLabs.Failure) -> HTTP.Reply.Message<HTTP.Reply.Nothing, ElevenLabsContracts4.V1.SpeechToText.Reply.CreateReply> {
        try await self.contract.v1.speechToText.create(
            ElevenLabsContracts4.V1.SpeechToText.Request.CreateQuery(token: token, enableLogging: enableLogging),
            ElevenLabsContracts4.V1.SpeechToText.Request.Create(
                modelId: modelId,
                file: file,
                languageCode: languageCode,
                secondaryLanguageCodes: secondaryLanguageCodes,
                numbersFormat: numbersFormat,
                transcriptEdit: transcriptEdit,
                tagAudioEvents: tagAudioEvents,
                numSpeakers: numSpeakers,
                timestampsGranularity: timestampsGranularity,
                diarize: diarize,
                diarizationThreshold: diarizationThreshold,
                additionalFormats: additionalFormats,
                fileFormat: fileFormat,
                cloudStorageUrl: cloudStorageUrl,
                sourceUrl: sourceUrl,
                webhook: webhook,
                webhookId: webhookId,
                temperature: temperature,
                seed: seed,
                useMultiChannel: useMultiChannel,
                multichannelOutputStyle: multichannelOutputStyle,
                webhookMetadata: webhookMetadata,
                entityDetection: entityDetection,
                noVerbatim: noVerbatim,
                useSpeakerLibrary: useSpeakerLibrary,
                detectSpeakerRoles: detectSpeakerRoles,
                inferSpeakerNames: inferSpeakerNames,
                entityRedaction: entityRedaction,
                entityRedactionMode: entityRedactionMode,
                keyterms: keyterms
            )
        )
    }
}
