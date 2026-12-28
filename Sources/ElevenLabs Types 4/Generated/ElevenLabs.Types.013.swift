public import ElevenLabs_Types_1
public import ElevenLabs_Types_2
public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct WorkspaceGroupResponseModel: Hashable, Sendable, JSON.Coded {
        public var name: String
        public var id: String
        public var members: [String]
        public var permissions: [ElevenLabs.WorkspaceGroupResponseModel.Permissions]?
        public var groupUsageLimit: ElevenLabs.WorkspaceGroupResponseModel.GroupUsageLimit?
        public var groupPvcLimit: ElevenLabs.WorkspaceGroupResponseModel.GroupPvcLimit?
        public var groupConcurrencyLimit: ElevenLabs.WorkspaceGroupResponseModel.GroupConcurrencyLimit?
        public var groupDubbingConcurrencyLimit: ElevenLabs.WorkspaceGroupResponseModel.GroupDubbingConcurrencyLimit?
        public var groupMusicConcurrencyLimit: ElevenLabs.WorkspaceGroupResponseModel.GroupMusicConcurrencyLimit?
        public var characterCount: Int64?
        public var isScimSynced: Bool?
        public var scimGroup: ElevenLabs.ScimGroupResponseModel?
        public var scimFrozen: Bool?

        public init(
            name: String,
            id: String,
            members: [String],
            permissions: [ElevenLabs.WorkspaceGroupResponseModel.Permissions]? = nil,
            groupUsageLimit: ElevenLabs.WorkspaceGroupResponseModel.GroupUsageLimit? = nil,
            groupPvcLimit: ElevenLabs.WorkspaceGroupResponseModel.GroupPvcLimit? = nil,
            groupConcurrencyLimit: ElevenLabs.WorkspaceGroupResponseModel.GroupConcurrencyLimit? = nil,
            groupDubbingConcurrencyLimit: ElevenLabs.WorkspaceGroupResponseModel.GroupDubbingConcurrencyLimit? = nil,
            groupMusicConcurrencyLimit: ElevenLabs.WorkspaceGroupResponseModel.GroupMusicConcurrencyLimit? = nil,
            characterCount: Int64? = nil,
            isScimSynced: Bool? = nil,
            scimGroup: ElevenLabs.ScimGroupResponseModel? = nil,
            scimFrozen: Bool? = nil
        ) {
            self.name = name
            self.id = id
            self.members = members
            self.permissions = permissions
            self.groupUsageLimit = groupUsageLimit
            self.groupPvcLimit = groupPvcLimit
            self.groupConcurrencyLimit = groupConcurrencyLimit
            self.groupDubbingConcurrencyLimit = groupDubbingConcurrencyLimit
            self.groupMusicConcurrencyLimit = groupMusicConcurrencyLimit
            self.characterCount = characterCount
            self.isScimSynced = isScimSynced
            self.scimGroup = scimGroup
            self.scimFrozen = scimFrozen
        }
    }
}

extension ElevenLabs.WorkspaceGroupResponseModel.Permissions {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "text_to_speech": .textToSpeech
            case "speech_to_speech": .speechToSpeech
            case "speech_to_text": .speechToText
            case "voice_lab": .voiceLab
            case "sound_effects": .soundEffects
            case "projects": .projects
            case "voiceover_studio": .voiceoverStudio
            case "dubbing": .dubbing
            case "audio_native": .audioNative
            case "conversational_ai": .conversationalAi
            case "conversational_ai_read": .conversationalAiRead
            case "architect": .architect
            case "agents_environment_variables_write": .agentsEnvironmentVariablesWrite
            case "voice_isolator": .voiceIsolator
            case "ai_speech_classifier": .aiSpeechClassifier
            case "synthid_detector": .synthidDetector
            case "watermark": .watermark
            case "add_voice_from_voice_library": .addVoiceFromVoiceLibrary
            case "create_instant_voice_clone": .createInstantVoiceClone
            case "create_professional_voice_clone": .createProfessionalVoiceClone
            case "create_user_api_key": .createUserApiKey
            case "publish_studio_project": .publishStudioProject
            case "music": .music
            case "image_video_generation": .imageVideoGeneration
            case "flows": .flows
            case "templates": .templates
            case "share_voice_externally": .shareVoiceExternally
            case "publish_voice_to_voice_library": .publishVoiceToVoiceLibrary
            case "view_fiat_balance": .viewFiatBalance
            case "workspace_analytics_full_read": .workspaceAnalyticsFullRead
            case "service_accounts_manage": .serviceAccountsManage
            case "webhooks_manage": .webhooksManage
            case "group_members_manage": .groupMembersManage
            case "workspace_members_invite": .workspaceMembersInvite
            case "workspace_members_remove": .workspaceMembersRemove
            case "workspace_members_update": .workspaceMembersUpdate
            case "terms_of_service_accept": .termsOfServiceAccept
            case "audit_log_read": .auditLogRead
            case "conversation_privacy_manage": .conversationPrivacyManage
            case "usage_limits_manage": .usageLimitsManage
            case "all_resources_access": .allResourcesAccess
            case "copy_resources_cross_workspace": .copyResourcesCrossWorkspace
            case "voice_design": .voiceDesign
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .textToSpeech: "text_to_speech"
        case .speechToSpeech: "speech_to_speech"
        case .speechToText: "speech_to_text"
        case .voiceLab: "voice_lab"
        case .soundEffects: "sound_effects"
        case .projects: "projects"
        case .voiceoverStudio: "voiceover_studio"
        case .dubbing: "dubbing"
        case .audioNative: "audio_native"
        case .conversationalAi: "conversational_ai"
        case .conversationalAiRead: "conversational_ai_read"
        case .architect: "architect"
        case .agentsEnvironmentVariablesWrite: "agents_environment_variables_write"
        case .voiceIsolator: "voice_isolator"
        case .aiSpeechClassifier: "ai_speech_classifier"
        case .synthidDetector: "synthid_detector"
        case .watermark: "watermark"
        case .addVoiceFromVoiceLibrary: "add_voice_from_voice_library"
        case .createInstantVoiceClone: "create_instant_voice_clone"
        case .createProfessionalVoiceClone: "create_professional_voice_clone"
        case .createUserApiKey: "create_user_api_key"
        case .publishStudioProject: "publish_studio_project"
        case .music: "music"
        case .imageVideoGeneration: "image_video_generation"
        case .flows: "flows"
        case .templates: "templates"
        case .shareVoiceExternally: "share_voice_externally"
        case .publishVoiceToVoiceLibrary: "publish_voice_to_voice_library"
        case .viewFiatBalance: "view_fiat_balance"
        case .workspaceAnalyticsFullRead: "workspace_analytics_full_read"
        case .serviceAccountsManage: "service_accounts_manage"
        case .webhooksManage: "webhooks_manage"
        case .groupMembersManage: "group_members_manage"
        case .workspaceMembersInvite: "workspace_members_invite"
        case .workspaceMembersRemove: "workspace_members_remove"
        case .workspaceMembersUpdate: "workspace_members_update"
        case .termsOfServiceAccept: "terms_of_service_accept"
        case .auditLogRead: "audit_log_read"
        case .conversationPrivacyManage: "conversation_privacy_manage"
        case .usageLimitsManage: "usage_limits_manage"
        case .allResourcesAccess: "all_resources_access"
        case .copyResourcesCrossWorkspace: "copy_resources_cross_workspace"
        case .voiceDesign: "voice_design"
        case .other(let value): value
        }
    }
}

extension ElevenLabs.WorkspaceGroupResponseModel.GroupUsageLimit {
    public static var coder: ElevenLabs.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isString && [.string("unlimited")].contains(json) { return .unlimited(try String.coder.parse(json: json)) }
                if json.isNumber { return .integer(try Int64.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .integer(let value): try Int64.coder.json(value)
                case .unlimited(let value): try String.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension ElevenLabs.WorkspaceGroupResponseModel.GroupPvcLimit {
    public static var coder: ElevenLabs.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isString && [.string("unlimited")].contains(json) { return .unlimited(try String.coder.parse(json: json)) }
                if json.isNumber { return .integer(try Int64.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .integer(let value): try Int64.coder.json(value)
                case .unlimited(let value): try String.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension ElevenLabs.WorkspaceGroupResponseModel.GroupConcurrencyLimit {
    public static var coder: ElevenLabs.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isString && [.string("unlimited")].contains(json) { return .unlimited(try String.coder.parse(json: json)) }
                if json.isNumber { return .integer(try Int64.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .integer(let value): try Int64.coder.json(value)
                case .unlimited(let value): try String.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension ElevenLabs.WorkspaceGroupResponseModel.GroupDubbingConcurrencyLimit {
    public static var coder: ElevenLabs.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isString && [.string("unlimited")].contains(json) { return .unlimited(try String.coder.parse(json: json)) }
                if json.isNumber { return .integer(try Int64.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .integer(let value): try Int64.coder.json(value)
                case .unlimited(let value): try String.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension ElevenLabs.WorkspaceGroupResponseModel.GroupMusicConcurrencyLimit {
    public static var coder: ElevenLabs.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isString && [.string("unlimited")].contains(json) { return .unlimited(try String.coder.parse(json: json)) }
                if json.isNumber { return .integer(try Int64.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .integer(let value): try Int64.coder.json(value)
                case .unlimited(let value): try String.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension ElevenLabs.WorkspaceGroupResponseModel {
    public enum Permissions: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case textToSpeech
        case speechToSpeech
        case speechToText
        case voiceLab
        case soundEffects
        case projects
        case voiceoverStudio
        case dubbing
        case audioNative
        case conversationalAi
        case conversationalAiRead
        case architect
        case agentsEnvironmentVariablesWrite
        case voiceIsolator
        case aiSpeechClassifier
        case synthidDetector
        case watermark
        case addVoiceFromVoiceLibrary
        case createInstantVoiceClone
        case createProfessionalVoiceClone
        case createUserApiKey
        case publishStudioProject
        case music
        case imageVideoGeneration
        case flows
        case templates
        case shareVoiceExternally
        case publishVoiceToVoiceLibrary
        case viewFiatBalance
        case workspaceAnalyticsFullRead
        case serviceAccountsManage
        case webhooksManage
        case groupMembersManage
        case workspaceMembersInvite
        case workspaceMembersRemove
        case workspaceMembersUpdate
        case termsOfServiceAccept
        case auditLogRead
        case conversationPrivacyManage
        case usageLimitsManage
        case allResourcesAccess
        case copyResourcesCrossWorkspace
        case voiceDesign
        case other(String)
    }
}

extension ElevenLabs.WorkspaceGroupResponseModel {
    public enum GroupUsageLimit: Hashable, Sendable, JSON.Coded {
        indirect case integer(Int64)
        indirect case unlimited(String)
        case other(JSON)
    }
}

extension ElevenLabs.WorkspaceGroupResponseModel {
    public enum GroupPvcLimit: Hashable, Sendable, JSON.Coded {
        indirect case integer(Int64)
        indirect case unlimited(String)
        case other(JSON)
    }
}

extension ElevenLabs.WorkspaceGroupResponseModel {
    public enum GroupConcurrencyLimit: Hashable, Sendable, JSON.Coded {
        indirect case integer(Int64)
        indirect case unlimited(String)
        case other(JSON)
    }
}

extension ElevenLabs.WorkspaceGroupResponseModel {
    public enum GroupDubbingConcurrencyLimit: Hashable, Sendable, JSON.Coded {
        indirect case integer(Int64)
        indirect case unlimited(String)
        case other(JSON)
    }
}

extension ElevenLabs.WorkspaceGroupResponseModel {
    public enum GroupMusicConcurrencyLimit: Hashable, Sendable, JSON.Coded {
        indirect case integer(Int64)
        indirect case unlimited(String)
        case other(JSON)
    }
}
