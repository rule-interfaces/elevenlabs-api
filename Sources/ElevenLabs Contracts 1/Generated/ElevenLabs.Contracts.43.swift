public import HTTP
public import HTTP_Router_Interface
public import Interface

extension ElevenLabsContracts1.V1.Convai.Agent {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct KnowledgeBase: KnowledgeBase.Interface, Sendable {
        public protocol Interface {
            var size: ElevenLabsContracts1.V1.Convai.Agent.KnowledgeBase.Size { get }
        }
    }
}

extension ElevenLabsContracts1.V1.Convai.Agent.KnowledgeBase: HTTP.Interface {}
