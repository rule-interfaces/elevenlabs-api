public import HTTP
public import HTTP_Router_Interface
public import Interface

extension ElevenLabsContracts1.V1.Convai.Agent {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct LlmUsage: LlmUsage.Interface, Sendable {
        public protocol Interface {
            var calculate: ElevenLabsContracts1.V1.Convai.Agent.LlmUsage.Calculate { get }
        }
    }
}

extension ElevenLabsContracts1.V1.Convai.Agent.LlmUsage: HTTP.Interface {}
