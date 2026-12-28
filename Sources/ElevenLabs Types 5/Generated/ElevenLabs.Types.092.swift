public import ElevenLabs_Types_1
public import ElevenLabs_Types_3
public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct WorkspaceApiKeyResponseModel: Hashable, Sendable, JSON.Coded {
        public var name: String
        public var hint: String
        public var keyId: String
        public var serviceAccountUserId: String
        public var hashedXiApiKey: String
        public var createdAtUnix: Int64?
        public var isDisabled: Bool?
        public var permissions: [ElevenLabs.WorkspaceApiKeyResponseModel.Permissions]?
        public var disableReason: ElevenLabs.WorkspaceApiKeyResponseModel.DisableReason?
        public var characterLimit: Int64?
        public var characterCount: Int64?
        public var allowedIps: [String]?
        public var thirdPartyDisableAllowed: Bool?
        public var platformLimits: ElevenLabs.PlatformLimits?
        public var expiresAtUnix: Int64?

        public init(
            name: String,
            hint: String,
            keyId: String,
            serviceAccountUserId: String,
            hashedXiApiKey: String,
            createdAtUnix: Int64? = nil,
            isDisabled: Bool? = nil,
            permissions: [ElevenLabs.WorkspaceApiKeyResponseModel.Permissions]? = nil,
            disableReason: ElevenLabs.WorkspaceApiKeyResponseModel.DisableReason? = nil,
            characterLimit: Int64? = nil,
            characterCount: Int64? = nil,
            allowedIps: [String]? = nil,
            thirdPartyDisableAllowed: Bool? = nil,
            platformLimits: ElevenLabs.PlatformLimits? = nil,
            expiresAtUnix: Int64? = nil
        ) {
            self.name = name
            self.hint = hint
            self.keyId = keyId
            self.serviceAccountUserId = serviceAccountUserId
            self.hashedXiApiKey = hashedXiApiKey
            self.createdAtUnix = createdAtUnix
            self.isDisabled = isDisabled
            self.permissions = permissions
            self.disableReason = disableReason
            self.characterLimit = characterLimit
            self.characterCount = characterCount
            self.allowedIps = allowedIps
            self.thirdPartyDisableAllowed = thirdPartyDisableAllowed
            self.platformLimits = platformLimits
            self.expiresAtUnix = expiresAtUnix
        }
    }
}

extension ElevenLabs.WorkspaceApiKeyResponseModel.Permissions {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "text_to_speech": .textToSpeech
            case "speech_to_speech": .speechToSpeech
            case "speech_to_text": .speechToText
            case "models_read": .modelsRead
            case "models_write": .modelsWrite
            case "voices_read": .voicesRead
            case "voices_write": .voicesWrite
            case "voice_collections_read": .voiceCollectionsRead
            case "voice_collections_write": .voiceCollectionsWrite
            case "speech_history_read": .speechHistoryRead
            case "speech_history_write": .speechHistoryWrite
            case "sound_generation": .soundGeneration
            case "audio_isolation": .audioIsolation
            case "voice_generation": .voiceGeneration
            case "dubbing_read": .dubbingRead
            case "dubbing_write": .dubbingWrite
            case "lipsync_read": .lipsyncRead
            case "lipsync_write": .lipsyncWrite
            case "pronunciation_dictionaries_read": .pronunciationDictionariesRead
            case "pronunciation_dictionaries_write": .pronunciationDictionariesWrite
            case "user_read": .userRead
            case "user_write": .userWrite
            case "projects_read": .projectsRead
            case "projects_write": .projectsWrite
            case "audio_native_read": .audioNativeRead
            case "audio_native_write": .audioNativeWrite
            case "workspace_read": .workspaceRead
            case "workspace_write": .workspaceWrite
            case "forced_alignment": .forcedAlignment
            case "convai_read": .convaiRead
            case "convai_write": .convaiWrite
            case "agents_architect": .agentsArchitect
            case "agents_environment_variables_write": .agentsEnvironmentVariablesWrite
            case "music_generation": .musicGeneration
            case "image_video_generation": .imageVideoGeneration
            case "flows": .flows
            case "templates": .templates
            case "add_voice_from_voice_library": .addVoiceFromVoiceLibrary
            case "create_instant_voice_clone": .createInstantVoiceClone
            case "create_professional_voice_clone": .createProfessionalVoiceClone
            case "publish_voice_to_voice_library": .publishVoiceToVoiceLibrary
            case "share_voice_externally": .shareVoiceExternally
            case "create_user_api_key": .createUserApiKey
            case "workspace_analytics_full_read": .workspaceAnalyticsFullRead
            case "webhooks_write": .webhooksWrite
            case "service_account_write": .serviceAccountWrite
            case "group_members_manage": .groupMembersManage
            case "workspace_members_read": .workspaceMembersRead
            case "workspace_members_invite": .workspaceMembersInvite
            case "workspace_members_update": .workspaceMembersUpdate
            case "workspace_members_remove": .workspaceMembersRemove
            case "terms_of_service_accept": .termsOfServiceAccept
            case "audit_log_read": .auditLogRead
            case "conversation_privacy_manage": .conversationPrivacyManage
            case "copy_resources_cross_workspace": .copyResourcesCrossWorkspace
            case "synthid_detector": .synthidDetector
            case "watermark": .watermark
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .textToSpeech: "text_to_speech"
        case .speechToSpeech: "speech_to_speech"
        case .speechToText: "speech_to_text"
        case .modelsRead: "models_read"
        case .modelsWrite: "models_write"
        case .voicesRead: "voices_read"
        case .voicesWrite: "voices_write"
        case .voiceCollectionsRead: "voice_collections_read"
        case .voiceCollectionsWrite: "voice_collections_write"
        case .speechHistoryRead: "speech_history_read"
        case .speechHistoryWrite: "speech_history_write"
        case .soundGeneration: "sound_generation"
        case .audioIsolation: "audio_isolation"
        case .voiceGeneration: "voice_generation"
        case .dubbingRead: "dubbing_read"
        case .dubbingWrite: "dubbing_write"
        case .lipsyncRead: "lipsync_read"
        case .lipsyncWrite: "lipsync_write"
        case .pronunciationDictionariesRead: "pronunciation_dictionaries_read"
        case .pronunciationDictionariesWrite: "pronunciation_dictionaries_write"
        case .userRead: "user_read"
        case .userWrite: "user_write"
        case .projectsRead: "projects_read"
        case .projectsWrite: "projects_write"
        case .audioNativeRead: "audio_native_read"
        case .audioNativeWrite: "audio_native_write"
        case .workspaceRead: "workspace_read"
        case .workspaceWrite: "workspace_write"
        case .forcedAlignment: "forced_alignment"
        case .convaiRead: "convai_read"
        case .convaiWrite: "convai_write"
        case .agentsArchitect: "agents_architect"
        case .agentsEnvironmentVariablesWrite: "agents_environment_variables_write"
        case .musicGeneration: "music_generation"
        case .imageVideoGeneration: "image_video_generation"
        case .flows: "flows"
        case .templates: "templates"
        case .addVoiceFromVoiceLibrary: "add_voice_from_voice_library"
        case .createInstantVoiceClone: "create_instant_voice_clone"
        case .createProfessionalVoiceClone: "create_professional_voice_clone"
        case .publishVoiceToVoiceLibrary: "publish_voice_to_voice_library"
        case .shareVoiceExternally: "share_voice_externally"
        case .createUserApiKey: "create_user_api_key"
        case .workspaceAnalyticsFullRead: "workspace_analytics_full_read"
        case .webhooksWrite: "webhooks_write"
        case .serviceAccountWrite: "service_account_write"
        case .groupMembersManage: "group_members_manage"
        case .workspaceMembersRead: "workspace_members_read"
        case .workspaceMembersInvite: "workspace_members_invite"
        case .workspaceMembersUpdate: "workspace_members_update"
        case .workspaceMembersRemove: "workspace_members_remove"
        case .termsOfServiceAccept: "terms_of_service_accept"
        case .auditLogRead: "audit_log_read"
        case .conversationPrivacyManage: "conversation_privacy_manage"
        case .copyResourcesCrossWorkspace: "copy_resources_cross_workspace"
        case .synthidDetector: "synthid_detector"
        case .watermark: "watermark"
        case .other(let value): value
        }
    }
}

extension ElevenLabs.WorkspaceApiKeyResponseModel.DisableReason {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "trial_ended": .trialEnded
            case "subscription_downgrade": .subscriptionDowngrade
            case "exposed_publicly": .exposedPublicly
            case "self_disabled": .selfDisabled
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .trialEnded: "trial_ended"
        case .subscriptionDowngrade: "subscription_downgrade"
        case .exposedPublicly: "exposed_publicly"
        case .selfDisabled: "self_disabled"
        case .other(let value): value
        }
    }
}

extension ElevenLabs.WorkspaceApiKeyResponseModel {
    public enum Permissions: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case textToSpeech
        case speechToSpeech
        case speechToText
        case modelsRead
        case modelsWrite
        case voicesRead
        case voicesWrite
        case voiceCollectionsRead
        case voiceCollectionsWrite
        case speechHistoryRead
        case speechHistoryWrite
        case soundGeneration
        case audioIsolation
        case voiceGeneration
        case dubbingRead
        case dubbingWrite
        case lipsyncRead
        case lipsyncWrite
        case pronunciationDictionariesRead
        case pronunciationDictionariesWrite
        case userRead
        case userWrite
        case projectsRead
        case projectsWrite
        case audioNativeRead
        case audioNativeWrite
        case workspaceRead
        case workspaceWrite
        case forcedAlignment
        case convaiRead
        case convaiWrite
        case agentsArchitect
        case agentsEnvironmentVariablesWrite
        case musicGeneration
        case imageVideoGeneration
        case flows
        case templates
        case addVoiceFromVoiceLibrary
        case createInstantVoiceClone
        case createProfessionalVoiceClone
        case publishVoiceToVoiceLibrary
        case shareVoiceExternally
        case createUserApiKey
        case workspaceAnalyticsFullRead
        case webhooksWrite
        case serviceAccountWrite
        case groupMembersManage
        case workspaceMembersRead
        case workspaceMembersInvite
        case workspaceMembersUpdate
        case workspaceMembersRemove
        case termsOfServiceAccept
        case auditLogRead
        case conversationPrivacyManage
        case copyResourcesCrossWorkspace
        case synthidDetector
        case watermark
        case other(String)
    }
}

extension ElevenLabs.WorkspaceApiKeyResponseModel {
    public enum DisableReason: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case trialEnded
        case subscriptionDowngrade
        case exposedPublicly
        case selfDisabled
        case other(String)
    }
}
