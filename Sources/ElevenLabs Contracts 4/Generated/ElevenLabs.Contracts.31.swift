public import ElevenLabs_Types
public import ElevenLabs_Types_3
public import Form
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension ElevenLabsContracts4.V1.Workspace {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Resources: Resources.Interface, Sendable {
        public protocol Interface {
            func get(resourceId: String, _ query: ElevenLabsContracts4.V1.Workspace.Resources.Request.GetQuery) async throws(ElevenLabs.Failure) -> ElevenLabs.ResourceMetadataResponseModel
            func share(resourceId: String, _ request: ElevenLabsContracts4.V1.Workspace.Resources.Request.Share) async throws(ElevenLabs.Failure) -> JSON
            func unshare(resourceId: String, _ request: ElevenLabsContracts4.V1.Workspace.Resources.Request.Unshare) async throws(ElevenLabs.Failure) -> JSON
        }
    }
}

extension ElevenLabsContracts4.V1.Workspace.Resources: HTTP.Interface {}

extension ElevenLabsContracts4.V1.Workspace.Resources.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/workspace/resources"
        \.resourceId
        HTTP.Query.form(ElevenLabsContracts4.V1.Workspace.Resources.Request.GetQuery.self)
    }
}

extension ElevenLabsContracts4.V1.Workspace.Resources.Share: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/workspace/resources"
        \.resourceId
        "share"
        HTTP.Body.json(ElevenLabsContracts4.V1.Workspace.Resources.Request.Share.self)
    }
}

extension ElevenLabsContracts4.V1.Workspace.Resources.Unshare: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/workspace/resources"
        \.resourceId
        "unshare"
        HTTP.Body.json(ElevenLabsContracts4.V1.Workspace.Resources.Request.Unshare.self)
    }
}

extension ElevenLabsContracts4.V1.Workspace.Resources {
    public enum Request {}
}

extension ElevenLabsContracts4.V1.Workspace.Resources.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var resourceType: ElevenLabsContracts4.V1.Workspace.Resources.Request.GetQuery.ResourceType

        public init(resourceType: ElevenLabsContracts4.V1.Workspace.Resources.Request.GetQuery.ResourceType) {
            self.resourceType = resourceType
        }
    }
}

extension ElevenLabsContracts4.V1.Workspace.Resources.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Share: Hashable, Sendable, JSON.Coded {
        public var role: ElevenLabsContracts4.V1.Workspace.Resources.Request.Share.Role
        public var resourceType: ElevenLabsContracts4.V1.Workspace.Resources.Request.Share.ResourceType
        public var userEmail: String?
        public var groupId: String?
        public var workspaceApiKeyId: String?

        public init(
            role: ElevenLabsContracts4.V1.Workspace.Resources.Request.Share.Role,
            resourceType: ElevenLabsContracts4.V1.Workspace.Resources.Request.Share.ResourceType,
            userEmail: String? = nil,
            groupId: String? = nil,
            workspaceApiKeyId: String? = nil
        ) {
            self.role = role
            self.resourceType = resourceType
            self.userEmail = userEmail
            self.groupId = groupId
            self.workspaceApiKeyId = workspaceApiKeyId
        }
    }
}

extension ElevenLabsContracts4.V1.Workspace.Resources.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Unshare: Hashable, Sendable, JSON.Coded {
        public var resourceType: ElevenLabsContracts4.V1.Workspace.Resources.Request.Unshare.ResourceType
        public var userEmail: String?
        public var groupId: String?
        public var workspaceApiKeyId: String?

        public init(resourceType: ElevenLabsContracts4.V1.Workspace.Resources.Request.Unshare.ResourceType, userEmail: String? = nil, groupId: String? = nil, workspaceApiKeyId: String? = nil) {
            self.resourceType = resourceType
            self.userEmail = userEmail
            self.groupId = groupId
            self.workspaceApiKeyId = workspaceApiKeyId
        }
    }
}

extension ElevenLabsContracts4.V1.Workspace.Resources.Request.GetQuery.ResourceType {
    public var description: String { rawValue }
}

extension ElevenLabsContracts4.V1.Workspace.Resources.Request.GetQuery {
    public enum ResourceType: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case voice
        case voiceCollection = "voice_collection"
        case pronunciationDictionary = "pronunciation_dictionary"
        case dubbing
        case dubbingProject = "dubbing_project"
        case project
        case convaiAgents = "convai_agents"
        case convaiKnowledgeBaseDocuments = "convai_knowledge_base_documents"
        case convaiTools = "convai_tools"
        case convaiSettings = "convai_settings"
        case convaiSecrets = "convai_secrets"
        case workspaceAuthConnections = "workspace_auth_connections"
        case convaiPhoneNumbers = "convai_phone_numbers"
        case convaiMcpServers = "convai_mcp_servers"
        case convaiApiIntegrationConnections = "convai_api_integration_connections"
        case convaiApiIntegrationTriggerConnections = "convai_api_integration_trigger_connections"
        case convaiBatchCalls = "convai_batch_calls"
        case convaiAgentResponseTests = "convai_agent_response_tests"
        case convaiTestSuiteInvocations = "convai_test_suite_invocations"
        case convaiCrawlJobs = "convai_crawl_jobs"
        case convaiCrawlTasks = "convai_crawl_tasks"
        case convaiKbExternalSyncJobs = "convai_kb_external_sync_jobs"
        case convaiWhatsappAccounts = "convai_whatsapp_accounts"
        case convaiAgentVersions = "convai_agent_versions"
        case convaiAgentBranches = "convai_agent_branches"
        case convaiAgentVersionsDeployments = "convai_agent_versions_deployments"
        case convaiAgentExperiments = "convai_agent_experiments"
        case convaiMemoryEntries = "convai_memory_entries"
        case convaiTemplates = "convai_templates"
        case dashboard
        case dashboardConfiguration = "dashboard_configuration"
        case convaiAgentDrafts = "convai_agent_drafts"
        case resourceLocators = "resource_locators"
        case assets
        case contentGenerations = "content_generations"
        case contentTemplates = "content_templates"
        case contentSkills = "content_skills"
        case songs
        case transcriptionTasks = "transcription_tasks"
        case avatars
        case avatarVideoGenerations = "avatar_video_generations"
        case resourceCollection = "resource_collection"
        case studioProjects = "studio_projects"
        case convaiAnalysisItems = "convai_analysis_items"
    }
}

extension ElevenLabsContracts4.V1.Workspace.Resources.Request.Share.Role {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "admin": .admin
            case "editor": .editor
            case "commenter": .commenter
            case "viewer": .viewer
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .admin: "admin"
        case .editor: "editor"
        case .commenter: "commenter"
        case .viewer: "viewer"
        case .other(let value): value
        }
    }
}

extension ElevenLabsContracts4.V1.Workspace.Resources.Request.Share.ResourceType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "voice": .voice
            case "voice_collection": .voiceCollection
            case "pronunciation_dictionary": .pronunciationDictionary
            case "dubbing": .dubbing
            case "dubbing_project": .dubbingProject
            case "project": .project
            case "convai_agents": .convaiAgents
            case "convai_knowledge_base_documents": .convaiKnowledgeBaseDocuments
            case "convai_tools": .convaiTools
            case "convai_settings": .convaiSettings
            case "convai_secrets": .convaiSecrets
            case "workspace_auth_connections": .workspaceAuthConnections
            case "convai_phone_numbers": .convaiPhoneNumbers
            case "convai_mcp_servers": .convaiMcpServers
            case "convai_api_integration_connections": .convaiApiIntegrationConnections
            case "convai_api_integration_trigger_connections": .convaiApiIntegrationTriggerConnections
            case "convai_batch_calls": .convaiBatchCalls
            case "convai_agent_response_tests": .convaiAgentResponseTests
            case "convai_test_suite_invocations": .convaiTestSuiteInvocations
            case "convai_crawl_jobs": .convaiCrawlJobs
            case "convai_crawl_tasks": .convaiCrawlTasks
            case "convai_kb_external_sync_jobs": .convaiKbExternalSyncJobs
            case "convai_whatsapp_accounts": .convaiWhatsappAccounts
            case "convai_agent_versions": .convaiAgentVersions
            case "convai_agent_branches": .convaiAgentBranches
            case "convai_agent_versions_deployments": .convaiAgentVersionsDeployments
            case "convai_agent_experiments": .convaiAgentExperiments
            case "convai_memory_entries": .convaiMemoryEntries
            case "convai_templates": .convaiTemplates
            case "dashboard": .dashboard
            case "dashboard_configuration": .dashboardConfiguration
            case "convai_agent_drafts": .convaiAgentDrafts
            case "resource_locators": .resourceLocators
            case "assets": .assets
            case "content_generations": .contentGenerations
            case "content_templates": .contentTemplates
            case "content_skills": .contentSkills
            case "songs": .songs
            case "transcription_tasks": .transcriptionTasks
            case "avatars": .avatars
            case "avatar_video_generations": .avatarVideoGenerations
            case "resource_collection": .resourceCollection
            case "studio_projects": .studioProjects
            case "convai_analysis_items": .convaiAnalysisItems
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .voice: "voice"
        case .voiceCollection: "voice_collection"
        case .pronunciationDictionary: "pronunciation_dictionary"
        case .dubbing: "dubbing"
        case .dubbingProject: "dubbing_project"
        case .project: "project"
        case .convaiAgents: "convai_agents"
        case .convaiKnowledgeBaseDocuments: "convai_knowledge_base_documents"
        case .convaiTools: "convai_tools"
        case .convaiSettings: "convai_settings"
        case .convaiSecrets: "convai_secrets"
        case .workspaceAuthConnections: "workspace_auth_connections"
        case .convaiPhoneNumbers: "convai_phone_numbers"
        case .convaiMcpServers: "convai_mcp_servers"
        case .convaiApiIntegrationConnections: "convai_api_integration_connections"
        case .convaiApiIntegrationTriggerConnections: "convai_api_integration_trigger_connections"
        case .convaiBatchCalls: "convai_batch_calls"
        case .convaiAgentResponseTests: "convai_agent_response_tests"
        case .convaiTestSuiteInvocations: "convai_test_suite_invocations"
        case .convaiCrawlJobs: "convai_crawl_jobs"
        case .convaiCrawlTasks: "convai_crawl_tasks"
        case .convaiKbExternalSyncJobs: "convai_kb_external_sync_jobs"
        case .convaiWhatsappAccounts: "convai_whatsapp_accounts"
        case .convaiAgentVersions: "convai_agent_versions"
        case .convaiAgentBranches: "convai_agent_branches"
        case .convaiAgentVersionsDeployments: "convai_agent_versions_deployments"
        case .convaiAgentExperiments: "convai_agent_experiments"
        case .convaiMemoryEntries: "convai_memory_entries"
        case .convaiTemplates: "convai_templates"
        case .dashboard: "dashboard"
        case .dashboardConfiguration: "dashboard_configuration"
        case .convaiAgentDrafts: "convai_agent_drafts"
        case .resourceLocators: "resource_locators"
        case .assets: "assets"
        case .contentGenerations: "content_generations"
        case .contentTemplates: "content_templates"
        case .contentSkills: "content_skills"
        case .songs: "songs"
        case .transcriptionTasks: "transcription_tasks"
        case .avatars: "avatars"
        case .avatarVideoGenerations: "avatar_video_generations"
        case .resourceCollection: "resource_collection"
        case .studioProjects: "studio_projects"
        case .convaiAnalysisItems: "convai_analysis_items"
        case .other(let value): value
        }
    }
}

extension ElevenLabsContracts4.V1.Workspace.Resources.Request.Share {
    public enum Role: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case admin
        case editor
        case commenter
        case viewer
        case other(String)
    }
}

extension ElevenLabsContracts4.V1.Workspace.Resources.Request.Share {
    public enum ResourceType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case voice
        case voiceCollection
        case pronunciationDictionary
        case dubbing
        case dubbingProject
        case project
        case convaiAgents
        case convaiKnowledgeBaseDocuments
        case convaiTools
        case convaiSettings
        case convaiSecrets
        case workspaceAuthConnections
        case convaiPhoneNumbers
        case convaiMcpServers
        case convaiApiIntegrationConnections
        case convaiApiIntegrationTriggerConnections
        case convaiBatchCalls
        case convaiAgentResponseTests
        case convaiTestSuiteInvocations
        case convaiCrawlJobs
        case convaiCrawlTasks
        case convaiKbExternalSyncJobs
        case convaiWhatsappAccounts
        case convaiAgentVersions
        case convaiAgentBranches
        case convaiAgentVersionsDeployments
        case convaiAgentExperiments
        case convaiMemoryEntries
        case convaiTemplates
        case dashboard
        case dashboardConfiguration
        case convaiAgentDrafts
        case resourceLocators
        case assets
        case contentGenerations
        case contentTemplates
        case contentSkills
        case songs
        case transcriptionTasks
        case avatars
        case avatarVideoGenerations
        case resourceCollection
        case studioProjects
        case convaiAnalysisItems
        case other(String)
    }
}

extension ElevenLabsContracts4.V1.Workspace.Resources.Request.Unshare.ResourceType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "voice": .voice
            case "voice_collection": .voiceCollection
            case "pronunciation_dictionary": .pronunciationDictionary
            case "dubbing": .dubbing
            case "dubbing_project": .dubbingProject
            case "project": .project
            case "convai_agents": .convaiAgents
            case "convai_knowledge_base_documents": .convaiKnowledgeBaseDocuments
            case "convai_tools": .convaiTools
            case "convai_settings": .convaiSettings
            case "convai_secrets": .convaiSecrets
            case "workspace_auth_connections": .workspaceAuthConnections
            case "convai_phone_numbers": .convaiPhoneNumbers
            case "convai_mcp_servers": .convaiMcpServers
            case "convai_api_integration_connections": .convaiApiIntegrationConnections
            case "convai_api_integration_trigger_connections": .convaiApiIntegrationTriggerConnections
            case "convai_batch_calls": .convaiBatchCalls
            case "convai_agent_response_tests": .convaiAgentResponseTests
            case "convai_test_suite_invocations": .convaiTestSuiteInvocations
            case "convai_crawl_jobs": .convaiCrawlJobs
            case "convai_crawl_tasks": .convaiCrawlTasks
            case "convai_kb_external_sync_jobs": .convaiKbExternalSyncJobs
            case "convai_whatsapp_accounts": .convaiWhatsappAccounts
            case "convai_agent_versions": .convaiAgentVersions
            case "convai_agent_branches": .convaiAgentBranches
            case "convai_agent_versions_deployments": .convaiAgentVersionsDeployments
            case "convai_agent_experiments": .convaiAgentExperiments
            case "convai_memory_entries": .convaiMemoryEntries
            case "convai_templates": .convaiTemplates
            case "dashboard": .dashboard
            case "dashboard_configuration": .dashboardConfiguration
            case "convai_agent_drafts": .convaiAgentDrafts
            case "resource_locators": .resourceLocators
            case "assets": .assets
            case "content_generations": .contentGenerations
            case "content_templates": .contentTemplates
            case "content_skills": .contentSkills
            case "songs": .songs
            case "transcription_tasks": .transcriptionTasks
            case "avatars": .avatars
            case "avatar_video_generations": .avatarVideoGenerations
            case "resource_collection": .resourceCollection
            case "studio_projects": .studioProjects
            case "convai_analysis_items": .convaiAnalysisItems
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .voice: "voice"
        case .voiceCollection: "voice_collection"
        case .pronunciationDictionary: "pronunciation_dictionary"
        case .dubbing: "dubbing"
        case .dubbingProject: "dubbing_project"
        case .project: "project"
        case .convaiAgents: "convai_agents"
        case .convaiKnowledgeBaseDocuments: "convai_knowledge_base_documents"
        case .convaiTools: "convai_tools"
        case .convaiSettings: "convai_settings"
        case .convaiSecrets: "convai_secrets"
        case .workspaceAuthConnections: "workspace_auth_connections"
        case .convaiPhoneNumbers: "convai_phone_numbers"
        case .convaiMcpServers: "convai_mcp_servers"
        case .convaiApiIntegrationConnections: "convai_api_integration_connections"
        case .convaiApiIntegrationTriggerConnections: "convai_api_integration_trigger_connections"
        case .convaiBatchCalls: "convai_batch_calls"
        case .convaiAgentResponseTests: "convai_agent_response_tests"
        case .convaiTestSuiteInvocations: "convai_test_suite_invocations"
        case .convaiCrawlJobs: "convai_crawl_jobs"
        case .convaiCrawlTasks: "convai_crawl_tasks"
        case .convaiKbExternalSyncJobs: "convai_kb_external_sync_jobs"
        case .convaiWhatsappAccounts: "convai_whatsapp_accounts"
        case .convaiAgentVersions: "convai_agent_versions"
        case .convaiAgentBranches: "convai_agent_branches"
        case .convaiAgentVersionsDeployments: "convai_agent_versions_deployments"
        case .convaiAgentExperiments: "convai_agent_experiments"
        case .convaiMemoryEntries: "convai_memory_entries"
        case .convaiTemplates: "convai_templates"
        case .dashboard: "dashboard"
        case .dashboardConfiguration: "dashboard_configuration"
        case .convaiAgentDrafts: "convai_agent_drafts"
        case .resourceLocators: "resource_locators"
        case .assets: "assets"
        case .contentGenerations: "content_generations"
        case .contentTemplates: "content_templates"
        case .contentSkills: "content_skills"
        case .songs: "songs"
        case .transcriptionTasks: "transcription_tasks"
        case .avatars: "avatars"
        case .avatarVideoGenerations: "avatar_video_generations"
        case .resourceCollection: "resource_collection"
        case .studioProjects: "studio_projects"
        case .convaiAnalysisItems: "convai_analysis_items"
        case .other(let value): value
        }
    }
}

extension ElevenLabsContracts4.V1.Workspace.Resources.Request.Unshare {
    public enum ResourceType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case voice
        case voiceCollection
        case pronunciationDictionary
        case dubbing
        case dubbingProject
        case project
        case convaiAgents
        case convaiKnowledgeBaseDocuments
        case convaiTools
        case convaiSettings
        case convaiSecrets
        case workspaceAuthConnections
        case convaiPhoneNumbers
        case convaiMcpServers
        case convaiApiIntegrationConnections
        case convaiApiIntegrationTriggerConnections
        case convaiBatchCalls
        case convaiAgentResponseTests
        case convaiTestSuiteInvocations
        case convaiCrawlJobs
        case convaiCrawlTasks
        case convaiKbExternalSyncJobs
        case convaiWhatsappAccounts
        case convaiAgentVersions
        case convaiAgentBranches
        case convaiAgentVersionsDeployments
        case convaiAgentExperiments
        case convaiMemoryEntries
        case convaiTemplates
        case dashboard
        case dashboardConfiguration
        case convaiAgentDrafts
        case resourceLocators
        case assets
        case contentGenerations
        case contentTemplates
        case contentSkills
        case songs
        case transcriptionTasks
        case avatars
        case avatarVideoGenerations
        case resourceCollection
        case studioProjects
        case convaiAnalysisItems
        case other(String)
    }
}
