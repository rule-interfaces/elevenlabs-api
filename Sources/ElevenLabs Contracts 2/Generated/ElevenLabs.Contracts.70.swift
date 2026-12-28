public import HTTP
public import HTTP_Router_Interface
public import Interface

extension ElevenLabsContracts2.V1.Convai {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Realtime: Realtime.Interface, Sendable {
        public protocol Interface {
            var conversationGroups: ElevenLabsContracts2.V1.Convai.Realtime.ConversationGroups { get }
            var conversations: ElevenLabsContracts2.V1.Convai.Realtime.Conversations { get }
            var clientSecrets: ElevenLabsContracts2.V1.Convai.Realtime.ClientSecrets { get }
        }
    }
}

extension ElevenLabsContracts2.V1.Convai.Realtime: HTTP.Interface {}
