public import ElevenLabs_Types
public import ElevenLabs_Types_5
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
import JSON

extension ElevenLabsContracts2.V1.Convai.Realtime {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct ClientSecrets: ClientSecrets.Interface, Sendable {
        public protocol Interface {
            func create(_ request: ElevenLabs.CreateClientSecretRequest) async throws(ElevenLabs.Failure) -> ElevenLabs.ClientSecretResponse
        }
    }
}

extension ElevenLabsContracts2.V1.Convai.Realtime.ClientSecrets: HTTP.Interface {}

extension ElevenLabsContracts2.V1.Convai.Realtime.ClientSecrets.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/convai/realtime/client_secrets"
        HTTP.Body.json(ElevenLabs.CreateClientSecretRequest.self)
    }
}
