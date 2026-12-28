public import ElevenLabs_Types
public import ElevenLabs_Types_1
public import ElevenLabs_Types_2
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
import JSON

extension ElevenLabsContracts3.V1.Voices.Collections {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Voice: Voice.Interface, Sendable {
        public protocol Interface {
            func add(collectionId: String, voiceId: String) async throws(ElevenLabs.Failure) -> ElevenLabs.AddVoiceToUserVoiceCollectionResponseModel
            func delete(collectionId: String, voiceId: String) async throws(ElevenLabs.Failure) -> ElevenLabs.RemoveVoiceFromUserVoiceCollectionResponseModel
        }
    }
}

extension ElevenLabsContracts3.V1.Voices.Collections.Voice: HTTP.Interface {}

extension ElevenLabsContracts3.V1.Voices.Collections.Voice.Add: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/voices/collections"
        \.collectionId
        "voice"
        \.voiceId
    }
}

extension ElevenLabsContracts3.V1.Voices.Collections.Voice.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "v1/voices/collections"
        \.collectionId
        "voice"
        \.voiceId
    }
}
