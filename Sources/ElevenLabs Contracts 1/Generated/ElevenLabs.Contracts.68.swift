public import HTTP
public import HTTP_Router_Interface
public import Interface

extension ElevenLabsContracts1.V1.Convai.Conversations {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Analysis: Analysis.Interface, Sendable {
        public protocol Interface {
            var run: ElevenLabsContracts1.V1.Convai.Conversations.Analysis.Run { get }
            var evaluations: ElevenLabsContracts1.V1.Convai.Conversations.Analysis.Evaluations { get }
        }
    }
}

extension ElevenLabsContracts1.V1.Convai.Conversations.Analysis: HTTP.Interface {}
