public import HTTP
public import HTTP_Router_Interface
public import Interface

extension ElevenLabsContracts5.V1 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Reception: Reception.Interface, Sendable {
        public protocol Interface {
            var services: ElevenLabsContracts5.V1.Reception.Services { get }
            var assets: ElevenLabsContracts5.V1.Reception.Assets { get }
            var products: ElevenLabsContracts5.V1.Reception.Products { get }
            var staff: ElevenLabsContracts5.V1.Reception.Staff { get }
            var customerFacingAgents: ElevenLabsContracts5.V1.Reception.CustomerFacingAgents { get }
            var pronunciationRules: ElevenLabsContracts5.V1.Reception.PronunciationRules { get }
            var phoneNumbers: ElevenLabsContracts5.V1.Reception.PhoneNumbers { get }
            var holidays: ElevenLabsContracts5.V1.Reception.Holidays { get }
            var locations: ElevenLabsContracts5.V1.Reception.Locations { get }
            var agentInfo: ElevenLabsContracts5.V1.Reception.AgentInfo { get }
            var knowledgeSources: ElevenLabsContracts5.V1.Reception.KnowledgeSources { get }
            var reseller: ElevenLabsContracts5.V1.Reception.Reseller { get }
            var team: ElevenLabsContracts5.V1.Reception.Team { get }
            var conversations: ElevenLabsContracts5.V1.Reception.Conversations { get }
        }
    }
}

extension ElevenLabsContracts5.V1.Reception: HTTP.Interface {}
