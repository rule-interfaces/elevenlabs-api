public import ElevenLabs_Types_1
public import ElevenLabs_Types_2
public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ResourceMetadataResponseModel: Hashable, Sendable, JSON.Coded {
        public var resourceId: String
        public var resourceType: ElevenLabs.ResourceMetadataResponseModel.ResourceType
        public var roleToGroupIds: [String: [String]]
        public var shareOptions: [ElevenLabs.ShareOptionResponseModel]
        public var resourceName: String?
        public var creatorUserId: String?
        public var anonymousAccessLevelOverride: ElevenLabs.ResourceMetadataResponseModel.AnonymousAccessLevelOverride?

        public init(
            resourceId: String,
            resourceType: ElevenLabs.ResourceMetadataResponseModel.ResourceType,
            roleToGroupIds: [String: [String]],
            shareOptions: [ElevenLabs.ShareOptionResponseModel],
            resourceName: String? = nil,
            creatorUserId: String? = nil,
            anonymousAccessLevelOverride: ElevenLabs.ResourceMetadataResponseModel.AnonymousAccessLevelOverride? = nil
        ) {
            self.resourceId = resourceId
            self.resourceType = resourceType
            self.roleToGroupIds = roleToGroupIds
            self.shareOptions = shareOptions
            self.resourceName = resourceName
            self.creatorUserId = creatorUserId
            self.anonymousAccessLevelOverride = anonymousAccessLevelOverride
        }
    }
}

extension ElevenLabs.ResourceMetadataResponseModel.ResourceType {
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

extension ElevenLabs.ResourceMetadataResponseModel.AnonymousAccessLevelOverride {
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

extension ElevenLabs.ResourceMetadataResponseModel {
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

extension ElevenLabs.ResourceMetadataResponseModel {
    public enum AnonymousAccessLevelOverride: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case admin
        case editor
        case commenter
        case viewer
        case other(String)
    }
}
