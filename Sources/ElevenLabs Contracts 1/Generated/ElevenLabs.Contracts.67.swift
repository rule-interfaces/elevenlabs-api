public import HTTP
public import HTTP_Router_Interface
public import Interface

extension ElevenLabsContracts1.V1.Convai.Conversations.Analysis {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Evaluations: Evaluations.Interface, Sendable {
        public protocol Interface {
            var run: ElevenLabsContracts1.V1.Convai.Conversations.Analysis.Evaluations.Run { get }
        }
    }
}

extension ElevenLabsContracts1.V1.Convai.Conversations.Analysis.Evaluations: HTTP.Interface {}
