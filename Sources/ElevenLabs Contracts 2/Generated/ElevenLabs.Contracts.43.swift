public import ElevenLabs_Types
public import ElevenLabs_Types_5
public import ElevenLabs_Types_6
public import HTTP
import HTTP_Router
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
import JSON

extension ElevenLabsContracts2.V1.Convai {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct BatchCalling: BatchCalling.Interface, Sendable {
        public protocol Interface {
            var submit: ElevenLabsContracts2.V1.Convai.BatchCalling.Submit { get }
            var workspace: ElevenLabsContracts2.V1.Convai.BatchCalling.Workspace { get }
            var export: ElevenLabsContracts2.V1.Convai.BatchCalling.Export { get }
            func get(batchId: String) async throws(ElevenLabs.Failure) -> ElevenLabs.BatchCallDetailedResponse
            func delete(batchId: String) async throws(ElevenLabs.Failure)
            func cancel(batchId: String) async throws(ElevenLabs.Failure) -> ElevenLabs.BatchCallResponse
            func retry(batchId: String) async throws(ElevenLabs.Failure) -> ElevenLabs.BatchCallResponse
        }
    }
}

extension ElevenLabsContracts2.V1.Convai.BatchCalling: HTTP.Interface {}

extension ElevenLabsContracts2.V1.Convai.BatchCalling.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        HTTP.Segments.Except("v1/convai/batch-calling/workspace")
        "v1/convai/batch-calling"
        \.batchId
    }
}

extension ElevenLabsContracts2.V1.Convai.BatchCalling.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "v1/convai/batch-calling"
        \.batchId
    }
}

extension ElevenLabsContracts2.V1.Convai.BatchCalling.Cancel: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/convai/batch-calling"
        \.batchId
        "cancel"
    }
}

extension ElevenLabsContracts2.V1.Convai.BatchCalling.Retry: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/convai/batch-calling"
        \.batchId
        "retry"
    }
}
