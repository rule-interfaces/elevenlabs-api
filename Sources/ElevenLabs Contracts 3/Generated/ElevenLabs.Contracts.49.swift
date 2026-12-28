public import ElevenLabs_Types
public import ElevenLabs_Types_1
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension ElevenLabsContracts3.V1.AudioNative {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Content: Content.Interface, Sendable {
        public protocol Interface {
            func create(_ request: ElevenLabsContracts3.V1.AudioNative.Content.Request.Create) async throws(ElevenLabs.Failure) -> ElevenLabs.AudioNativeEditContentResponseModel
        }
    }
}

extension ElevenLabsContracts3.V1.AudioNative.Content: HTTP.Interface {}

extension ElevenLabsContracts3.V1.AudioNative.Content.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/audio-native/content"
        HTTP.Body.json(ElevenLabsContracts3.V1.AudioNative.Content.Request.Create.self)
    }
}

extension ElevenLabsContracts3.V1.AudioNative.Content {
    public enum Request {}
}

extension ElevenLabsContracts3.V1.AudioNative.Content.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var url: String
        public var author: String?
        public var title: String?

        public init(url: String, author: String? = nil, title: String? = nil) {
            self.url = url
            self.author = author
            self.title = title
        }
    }
}
