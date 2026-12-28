public import ElevenLabs_Types
public import ElevenLabs_Types_1
public import ElevenLabs_Types_2
public import Form
public import Form_Macros
public import HTTP
public import HTTP_Router
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import HTTP_Router_Multipart
import IETF_RFC_9110
public import Interface
import JSON

extension ElevenLabsContracts4.V1.Productions.Orders {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Media: Media.Interface, Sendable {
        public protocol Interface {
            func create(orderId: String, _ request: ElevenLabsContracts4.V1.Productions.Orders.Media.Request.Create) async throws(ElevenLabs.Failure) -> ElevenLabs.RegisterMediaResponse
            func get(orderId: String, mediaId: String) async throws(ElevenLabs.Failure) -> ElevenLabs.OrderMediaResponse
        }
    }
}

extension ElevenLabsContracts4.V1.Productions.Orders.Media: HTTP.Interface {}

extension ElevenLabsContracts4.V1.Productions.Orders.Media.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/productions/orders"
        \.orderId
        "media"
        HTTP.Body.multipart(ElevenLabsContracts4.V1.Productions.Orders.Media.Request.Create.self)
    }
}

extension ElevenLabsContracts4.V1.Productions.Orders.Media.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/productions/orders"
        \.orderId
        "media"
        \.mediaId
    }
}

extension ElevenLabsContracts4.V1.Productions.Orders.Media {
    public enum Request {}
}

extension ElevenLabsContracts4.V1.Productions.Orders.Media.Request {
    public struct Create: Hashable, Sendable, HTTP.Body.Multipart.Upload {
        public var declaredLanguage: String
        public var media: HTTP.Body.Multipart.File?
        public var mediaUrl: String?
        public var mediaUrlFilename: String?
        public var mediaUrlContentType: String?

        public init(declaredLanguage: String, media: HTTP.Body.Multipart.File? = nil, mediaUrl: String? = nil, mediaUrlFilename: String? = nil, mediaUrlContentType: String? = nil) {
            self.declaredLanguage = declaredLanguage
            self.media = media
            self.mediaUrl = mediaUrl
            self.mediaUrlFilename = mediaUrlFilename
            self.mediaUrlContentType = mediaUrlContentType
        }
    }
}

extension ElevenLabsContracts4.V1.Productions.Orders.Media.Request.Create {
    public init?(values: Values, files: [String: [HTTP.Body.Multipart.File]]) {
        self.init(
            declaredLanguage: values.declaredLanguage,
            media: files["media"]?.first,
            mediaUrl: values.mediaUrl,
            mediaUrlFilename: values.mediaUrlFilename,
            mediaUrlContentType: values.mediaUrlContentType
        )
    }

    public var values: Values { .init(declaredLanguage: declaredLanguage, mediaUrl: mediaUrl, mediaUrlFilename: mediaUrlFilename, mediaUrlContentType: mediaUrlContentType) }

    public var files: [String: [HTTP.Body.Multipart.File]] {
        var parts: [String: [HTTP.Body.Multipart.File]] = [:]
        parts["media"] = media.map { [$0] }
        return parts
    }
}

extension ElevenLabsContracts4.V1.Productions.Orders.Media.Request.Create {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        public var declaredLanguage: String
        public var mediaUrl: String?
        public var mediaUrlFilename: String?
        public var mediaUrlContentType: String?

        public init(declaredLanguage: String, mediaUrl: String? = nil, mediaUrlFilename: String? = nil, mediaUrlContentType: String? = nil) {
            self.declaredLanguage = declaredLanguage
            self.mediaUrl = mediaUrl
            self.mediaUrlFilename = mediaUrlFilename
            self.mediaUrlContentType = mediaUrlContentType
        }
    }
}
