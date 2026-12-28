public import ElevenLabs_Contracts_1
public import ElevenLabs_Contracts_2
public import HTTP
public import HTTP_Router_Interface
public import Interface

extension ElevenLabsContracts6.V1 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Convai: Convai.Interface, Sendable {
        public protocol Interface {
            var conversation: ElevenLabsContracts1.V1.Convai.Conversation { get }
            var twilio: ElevenLabsContracts1.V1.Convai.Twilio { get }
            var exotel: ElevenLabsContracts1.V1.Convai.Exotel { get }
            var whatsapp: ElevenLabsContracts1.V1.Convai.Whatsapp { get }
            var agents: ElevenLabsContracts1.V1.Convai.Agents { get }
            var agent: ElevenLabsContracts1.V1.Convai.Agent { get }
            var agentTesting: ElevenLabsContracts1.V1.Convai.AgentTesting { get }
            var testInvocations: ElevenLabsContracts1.V1.Convai.TestInvocations { get }
            var conversations: ElevenLabsContracts1.V1.Convai.Conversations { get }
            var users: ElevenLabsContracts1.V1.Convai.Users { get }
            var tags: ElevenLabsContracts1.V1.Convai.Tags { get }
            var issues: ElevenLabsContracts1.V1.Convai.Issues { get }
            var triageTickets: ElevenLabsContracts1.V1.Convai.TriageTickets { get }
            var phoneNumbers: ElevenLabsContracts2.V1.Convai.PhoneNumbers { get }
            var v2: ElevenLabsContracts2.V1.Convai.V2 { get }
            var llmUsage: ElevenLabsContracts2.V1.Convai.LlmUsage { get }
            var llm: ElevenLabsContracts2.V1.Convai.Llm { get }
            var analytics: ElevenLabsContracts2.V1.Convai.Analytics { get }
            var knowledgeBase: ElevenLabsContracts2.V1.Convai.KnowledgeBase { get }
            var tools: ElevenLabsContracts2.V1.Convai.Tools { get }
            var analysisItems: ElevenLabsContracts2.V1.Convai.AnalysisItems { get }
            var settings: ElevenLabsContracts2.V1.Convai.Settings { get }
            var secrets: ElevenLabsContracts2.V1.Convai.Secrets { get }
            var batchCalling: ElevenLabsContracts2.V1.Convai.BatchCalling { get }
            var sipTrunk: ElevenLabsContracts2.V1.Convai.SipTrunk { get }
            var mcpServers: ElevenLabsContracts2.V1.Convai.McpServers { get }
            var whatsappAccounts: ElevenLabsContracts2.V1.Convai.WhatsappAccounts { get }
            var outboundCampaigns: ElevenLabsContracts2.V1.Convai.OutboundCampaigns { get }
            var environmentVariables: ElevenLabsContracts2.V1.Convai.EnvironmentVariables { get }
            var environments: ElevenLabsContracts2.V1.Convai.Environments { get }
            var realtime: ElevenLabsContracts2.V1.Convai.Realtime { get }
        }
    }
}

extension ElevenLabsContracts6.V1.Convai: HTTP.Interface {}

extension ElevenLabsContracts6.V1.Convai {
    public typealias Conversation = ElevenLabsContracts1.V1.Convai.Conversation
}

extension ElevenLabsContracts6.V1.Convai {
    public typealias Twilio = ElevenLabsContracts1.V1.Convai.Twilio
}

extension ElevenLabsContracts6.V1.Convai {
    public typealias Exotel = ElevenLabsContracts1.V1.Convai.Exotel
}

extension ElevenLabsContracts6.V1.Convai {
    public typealias Whatsapp = ElevenLabsContracts1.V1.Convai.Whatsapp
}

extension ElevenLabsContracts6.V1.Convai {
    public typealias Agents = ElevenLabsContracts1.V1.Convai.Agents
}

extension ElevenLabsContracts6.V1.Convai {
    public typealias Agent = ElevenLabsContracts1.V1.Convai.Agent
}

extension ElevenLabsContracts6.V1.Convai {
    public typealias AgentTesting = ElevenLabsContracts1.V1.Convai.AgentTesting
}

extension ElevenLabsContracts6.V1.Convai {
    public typealias TestInvocations = ElevenLabsContracts1.V1.Convai.TestInvocations
}

extension ElevenLabsContracts6.V1.Convai {
    public typealias Conversations = ElevenLabsContracts1.V1.Convai.Conversations
}

extension ElevenLabsContracts6.V1.Convai {
    public typealias Users = ElevenLabsContracts1.V1.Convai.Users
}

extension ElevenLabsContracts6.V1.Convai {
    public typealias Tags = ElevenLabsContracts1.V1.Convai.Tags
}

extension ElevenLabsContracts6.V1.Convai {
    public typealias Issues = ElevenLabsContracts1.V1.Convai.Issues
}

extension ElevenLabsContracts6.V1.Convai {
    public typealias TriageTickets = ElevenLabsContracts1.V1.Convai.TriageTickets
}

extension ElevenLabsContracts6.V1.Convai {
    public typealias PhoneNumbers = ElevenLabsContracts2.V1.Convai.PhoneNumbers
}

extension ElevenLabsContracts6.V1.Convai {
    public typealias V2 = ElevenLabsContracts2.V1.Convai.V2
}

extension ElevenLabsContracts6.V1.Convai {
    public typealias LlmUsage = ElevenLabsContracts2.V1.Convai.LlmUsage
}

extension ElevenLabsContracts6.V1.Convai {
    public typealias Llm = ElevenLabsContracts2.V1.Convai.Llm
}

extension ElevenLabsContracts6.V1.Convai {
    public typealias Analytics = ElevenLabsContracts2.V1.Convai.Analytics
}

extension ElevenLabsContracts6.V1.Convai {
    public typealias KnowledgeBase = ElevenLabsContracts2.V1.Convai.KnowledgeBase
}

extension ElevenLabsContracts6.V1.Convai {
    public typealias Tools = ElevenLabsContracts2.V1.Convai.Tools
}

extension ElevenLabsContracts6.V1.Convai {
    public typealias AnalysisItems = ElevenLabsContracts2.V1.Convai.AnalysisItems
}

extension ElevenLabsContracts6.V1.Convai {
    public typealias Settings = ElevenLabsContracts2.V1.Convai.Settings
}

extension ElevenLabsContracts6.V1.Convai {
    public typealias Secrets = ElevenLabsContracts2.V1.Convai.Secrets
}

extension ElevenLabsContracts6.V1.Convai {
    public typealias BatchCalling = ElevenLabsContracts2.V1.Convai.BatchCalling
}

extension ElevenLabsContracts6.V1.Convai {
    public typealias SipTrunk = ElevenLabsContracts2.V1.Convai.SipTrunk
}

extension ElevenLabsContracts6.V1.Convai {
    public typealias McpServers = ElevenLabsContracts2.V1.Convai.McpServers
}

extension ElevenLabsContracts6.V1.Convai {
    public typealias WhatsappAccounts = ElevenLabsContracts2.V1.Convai.WhatsappAccounts
}

extension ElevenLabsContracts6.V1.Convai {
    public typealias OutboundCampaigns = ElevenLabsContracts2.V1.Convai.OutboundCampaigns
}

extension ElevenLabsContracts6.V1.Convai {
    public typealias EnvironmentVariables = ElevenLabsContracts2.V1.Convai.EnvironmentVariables
}

extension ElevenLabsContracts6.V1.Convai {
    public typealias Environments = ElevenLabsContracts2.V1.Convai.Environments
}

extension ElevenLabsContracts6.V1.Convai {
    public typealias Realtime = ElevenLabsContracts2.V1.Convai.Realtime
}
