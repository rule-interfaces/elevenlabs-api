public import HTTP
public import HTTP_Router_Interface
public import Interface

extension ElevenLabsContracts1.V1.Convai {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Agent: Agent.Interface, Sendable {
        public protocol Interface {
            var knowledgeBase: ElevenLabsContracts1.V1.Convai.Agent.KnowledgeBase { get }
            var llmUsage: ElevenLabsContracts1.V1.Convai.Agent.LlmUsage { get }
        }
    }
}

extension ElevenLabsContracts1.V1.Convai.Agent: HTTP.Interface {}
