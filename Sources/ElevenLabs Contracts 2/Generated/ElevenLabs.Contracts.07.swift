public import ElevenLabs_Types
public import ElevenLabs_Types_5
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
import JSON

extension ElevenLabsContracts2.V1.Convai.Llm {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct List: List.Interface, Sendable {
        public protocol Interface {
            func list() async throws(ElevenLabs.Failure) -> ElevenLabs.LLMListResponseModel
        }
    }
}

extension ElevenLabsContracts2.V1.Convai.Llm.List: HTTP.Interface {}

extension ElevenLabsContracts2.V1.Convai.Llm.List.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/convai/llm/list"
    }
}
