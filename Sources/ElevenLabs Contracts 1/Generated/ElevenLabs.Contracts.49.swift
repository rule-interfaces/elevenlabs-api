public import ElevenLabs_Types
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension ElevenLabsContracts1.V1.Convai.AgentTesting {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct BulkMove: BulkMove.Interface, Sendable {
        public protocol Interface {
            func create(_ request: ElevenLabsContracts1.V1.Convai.AgentTesting.BulkMove.Request.Create) async throws(ElevenLabs.Failure) -> JSON
        }
    }
}

extension ElevenLabsContracts1.V1.Convai.AgentTesting.BulkMove: HTTP.Interface {}

extension ElevenLabsContracts1.V1.Convai.AgentTesting.BulkMove.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/convai/agent-testing/bulk-move"
        HTTP.Body.json(ElevenLabsContracts1.V1.Convai.AgentTesting.BulkMove.Request.Create.self)
    }
}

extension ElevenLabsContracts1.V1.Convai.AgentTesting.BulkMove {
    public enum Request {}
}

extension ElevenLabsContracts1.V1.Convai.AgentTesting.BulkMove.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var entityIds: [String]
        public var moveTo: String?

        public init(entityIds: [String], moveTo: String? = nil) {
            self.entityIds = entityIds
            self.moveTo = moveTo
        }
    }
}
