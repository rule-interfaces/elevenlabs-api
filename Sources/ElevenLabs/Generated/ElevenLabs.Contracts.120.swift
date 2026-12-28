public import ElevenLabs_Calls_1
import ElevenLabs_Contracts_4
public import ElevenLabs_Types
public import ElevenLabs_Types_2
public import HTTP
public import HTTP_Router
public import HTTP_Router_Multipart

extension ElevenLabs.Path.V1.Productions.Order {
    public struct Media: Sendable {
        package let contract: ElevenLabsContracts.API
        package let orderId: String
    }
}

extension ElevenLabs.Path.V1.Productions.Order {
    public var media: ElevenLabs.Path.V1.Productions.Order.Media { .init(contract: contract, orderId: orderId) }
}

extension ElevenLabs.Path.V1.Productions.Order.Media {
    public func create(
        declaredLanguage: String,
        media: HTTP.Body.Multipart.File? = nil,
        mediaUrl: String? = nil,
        mediaUrlFilename: String? = nil,
        mediaUrlContentType: String? = nil
    ) async throws(ElevenLabs.Failure) -> ElevenLabs.RegisterMediaResponse {
        try await self.contract.v1.productions.orders.media.create(
            orderId: self.orderId,
            ElevenLabsContracts4.V1.Productions.Orders.Media.Request.Create(
                declaredLanguage: declaredLanguage,
                media: media,
                mediaUrl: mediaUrl,
                mediaUrlFilename: mediaUrlFilename,
                mediaUrlContentType: mediaUrlContentType
            )
        )
    }
}
