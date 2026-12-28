public import ElevenLabs_Types
public import ElevenLabs_Types_1
public import ElevenLabs_Types_2
public import ElevenLabs_Types_3
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension ElevenLabsContracts3.V1.Voices {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Collections: Collections.Interface, Sendable {
        public protocol Interface {
            var voice: ElevenLabsContracts3.V1.Voices.Collections.Voice { get }
            func list() async throws(ElevenLabs.Failure) -> ElevenLabs.GetUserVoiceCollectionsResponseModel
            func create(_ request: ElevenLabsContracts3.V1.Voices.Collections.Request.Create) async throws(ElevenLabs.Failure) -> ElevenLabs.UserVoiceCollectionResponseModel
            func get(collectionId: String) async throws(ElevenLabs.Failure) -> ElevenLabs.UserVoiceCollectionResponseModel
            func update(collectionId: String, _ request: ElevenLabsContracts3.V1.Voices.Collections.Request.Update) async throws(ElevenLabs.Failure) -> ElevenLabs.UserVoiceCollectionResponseModel
            func delete(collectionId: String) async throws(ElevenLabs.Failure) -> ElevenLabs.DeleteUserVoiceCollectionResponseModel
        }
    }
}

extension ElevenLabsContracts3.V1.Voices.Collections: HTTP.Interface {}

extension ElevenLabsContracts3.V1.Voices.Collections.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/voices/collections"
    }
}

extension ElevenLabsContracts3.V1.Voices.Collections.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/voices/collections"
        HTTP.Body.json(ElevenLabsContracts3.V1.Voices.Collections.Request.Create.self)
    }
}

extension ElevenLabsContracts3.V1.Voices.Collections.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/voices/collections"
        \.collectionId
    }
}

extension ElevenLabsContracts3.V1.Voices.Collections.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "v1/voices/collections"
        \.collectionId
        HTTP.Body.json(ElevenLabsContracts3.V1.Voices.Collections.Request.Update.self)
    }
}

extension ElevenLabsContracts3.V1.Voices.Collections.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "v1/voices/collections"
        \.collectionId
    }
}

extension ElevenLabsContracts3.V1.Voices.Collections {
    public enum Request {}
}

extension ElevenLabsContracts3.V1.Voices.Collections.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var title: String
        public var icon: String

        public init(title: String, icon: String) {
            self.title = title
            self.icon = icon
        }
    }
}

extension ElevenLabsContracts3.V1.Voices.Collections.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var title: String?
        public var icon: String?

        public init(title: String? = nil, icon: String? = nil) {
            self.title = title
            self.icon = icon
        }
    }
}
