public import HTTP
public import HTTP_Router_Interface
public import Interface

extension ElevenLabsContracts1.V1.Convai {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Conversation: Conversation.Interface, Sendable {
        public protocol Interface {
            var getSignedUrl: ElevenLabsContracts1.V1.Convai.Conversation.GetSignedUrl { get }
            var token: ElevenLabsContracts1.V1.Convai.Conversation.Token { get }
        }
    }
}

extension ElevenLabsContracts1.V1.Convai.Conversation: HTTP.Interface {}
