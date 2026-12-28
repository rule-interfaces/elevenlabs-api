public import ElevenLabs_Types
public import ElevenLabs_Types_2
public import ElevenLabs_Types_5
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension ElevenLabsContracts4.V1.ServiceAccounts {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct ApiKeys: ApiKeys.Interface, Sendable {
        public protocol Interface {
            func list(serviceAccountUserId: String) async throws(ElevenLabs.Failure) -> ElevenLabs.WorkspaceApiKeyListResponseModel
            func create(
                serviceAccountUserId: String,
                _ request: ElevenLabsContracts4.V1.ServiceAccounts.ApiKeys.Request.Create
            ) async throws(ElevenLabs.Failure) -> ElevenLabs.WorkspaceCreateApiKeyResponseModel
            func update(serviceAccountUserId: String, apiKeyId: String, _ request: ElevenLabsContracts4.V1.ServiceAccounts.ApiKeys.Request.Update) async throws(ElevenLabs.Failure) -> JSON
            func delete(serviceAccountUserId: String, apiKeyId: String) async throws(ElevenLabs.Failure) -> JSON
            func disable(serviceAccountUserId: String, apiKeyId: String) async throws(ElevenLabs.Failure) -> JSON
        }
    }
}

extension ElevenLabsContracts4.V1.ServiceAccounts.ApiKeys: HTTP.Interface {}

extension ElevenLabsContracts4.V1.ServiceAccounts.ApiKeys.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/service-accounts"
        \.serviceAccountUserId
        "api-keys"
    }
}

extension ElevenLabsContracts4.V1.ServiceAccounts.ApiKeys.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/service-accounts"
        \.serviceAccountUserId
        "api-keys"
        HTTP.Body.json(ElevenLabsContracts4.V1.ServiceAccounts.ApiKeys.Request.Create.self)
    }
}

extension ElevenLabsContracts4.V1.ServiceAccounts.ApiKeys.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "v1/service-accounts"
        \.serviceAccountUserId
        "api-keys"
        \.apiKeyId
        HTTP.Body.json(ElevenLabsContracts4.V1.ServiceAccounts.ApiKeys.Request.Update.self)
    }
}

extension ElevenLabsContracts4.V1.ServiceAccounts.ApiKeys.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "v1/service-accounts"
        \.serviceAccountUserId
        "api-keys"
        \.apiKeyId
    }
}

extension ElevenLabsContracts4.V1.ServiceAccounts.ApiKeys.Disable: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/service-accounts"
        \.serviceAccountUserId
        "api-keys"
        \.apiKeyId
        "disable"
    }
}

extension ElevenLabsContracts4.V1.ServiceAccounts.ApiKeys {
    public enum Request {}
}

extension ElevenLabsContracts4.V1.ServiceAccounts.ApiKeys.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var name: String
        public var permissions: ElevenLabsContracts4.V1.ServiceAccounts.ApiKeys.Request.Create.Permissions
        public var characterLimit: Int64?
        public var allowedIps: [String]?
        public var thirdPartyDisableAllowed: Bool?
        public var ttsConcurrencyLimit: Int64?
        public var dubbingConcurrencyLimit: Int64?
        public var musicConcurrencyLimit: Int64?
        public var expiresAtUnix: Int64?

        public init(
            name: String,
            permissions: ElevenLabsContracts4.V1.ServiceAccounts.ApiKeys.Request.Create.Permissions,
            characterLimit: Int64? = nil,
            allowedIps: [String]? = nil,
            thirdPartyDisableAllowed: Bool? = nil,
            ttsConcurrencyLimit: Int64? = nil,
            dubbingConcurrencyLimit: Int64? = nil,
            musicConcurrencyLimit: Int64? = nil,
            expiresAtUnix: Int64? = nil
        ) {
            self.name = name
            self.permissions = permissions
            self.characterLimit = characterLimit
            self.allowedIps = allowedIps
            self.thirdPartyDisableAllowed = thirdPartyDisableAllowed
            self.ttsConcurrencyLimit = ttsConcurrencyLimit
            self.dubbingConcurrencyLimit = dubbingConcurrencyLimit
            self.musicConcurrencyLimit = musicConcurrencyLimit
            self.expiresAtUnix = expiresAtUnix
        }
    }
}

extension ElevenLabsContracts4.V1.ServiceAccounts.ApiKeys.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var isEnabled: ElevenLabsContracts4.V1.ServiceAccounts.ApiKeys.Request.Update.IsEnabled?
        public var name: String?
        public var permissions: ElevenLabsContracts4.V1.ServiceAccounts.ApiKeys.Request.Update.Permissions?
        public var characterLimit: ElevenLabsContracts4.V1.ServiceAccounts.ApiKeys.Request.Update.CharacterLimit?
        public var allowedIps: ElevenLabsContracts4.V1.ServiceAccounts.ApiKeys.Request.Update.AllowedIps?
        public var thirdPartyDisableAllowed: ElevenLabsContracts4.V1.ServiceAccounts.ApiKeys.Request.Update.ThirdPartyDisableAllowed?
        public var ttsConcurrencyLimit: ElevenLabsContracts4.V1.ServiceAccounts.ApiKeys.Request.Update.TtsConcurrencyLimit?
        public var dubbingConcurrencyLimit: ElevenLabsContracts4.V1.ServiceAccounts.ApiKeys.Request.Update.DubbingConcurrencyLimit?
        public var musicConcurrencyLimit: ElevenLabsContracts4.V1.ServiceAccounts.ApiKeys.Request.Update.MusicConcurrencyLimit?
        public var expiresAtUnix: ElevenLabsContracts4.V1.ServiceAccounts.ApiKeys.Request.Update.ExpiresAtUnix?

        public init(
            isEnabled: ElevenLabsContracts4.V1.ServiceAccounts.ApiKeys.Request.Update.IsEnabled? = nil,
            name: String? = nil,
            permissions: ElevenLabsContracts4.V1.ServiceAccounts.ApiKeys.Request.Update.Permissions? = nil,
            characterLimit: ElevenLabsContracts4.V1.ServiceAccounts.ApiKeys.Request.Update.CharacterLimit? = nil,
            allowedIps: ElevenLabsContracts4.V1.ServiceAccounts.ApiKeys.Request.Update.AllowedIps? = nil,
            thirdPartyDisableAllowed: ElevenLabsContracts4.V1.ServiceAccounts.ApiKeys.Request.Update.ThirdPartyDisableAllowed? = nil,
            ttsConcurrencyLimit: ElevenLabsContracts4.V1.ServiceAccounts.ApiKeys.Request.Update.TtsConcurrencyLimit? = nil,
            dubbingConcurrencyLimit: ElevenLabsContracts4.V1.ServiceAccounts.ApiKeys.Request.Update.DubbingConcurrencyLimit? = nil,
            musicConcurrencyLimit: ElevenLabsContracts4.V1.ServiceAccounts.ApiKeys.Request.Update.MusicConcurrencyLimit? = nil,
            expiresAtUnix: ElevenLabsContracts4.V1.ServiceAccounts.ApiKeys.Request.Update.ExpiresAtUnix? = nil
        ) {
            self.isEnabled = isEnabled
            self.name = name
            self.permissions = permissions
            self.characterLimit = characterLimit
            self.allowedIps = allowedIps
            self.thirdPartyDisableAllowed = thirdPartyDisableAllowed
            self.ttsConcurrencyLimit = ttsConcurrencyLimit
            self.dubbingConcurrencyLimit = dubbingConcurrencyLimit
            self.musicConcurrencyLimit = musicConcurrencyLimit
            self.expiresAtUnix = expiresAtUnix
        }
    }
}

extension ElevenLabsContracts4.V1.ServiceAccounts.ApiKeys.Request.Create.Permissions.List {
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

extension ElevenLabsContracts4.V1.ServiceAccounts.ApiKeys.Request.Create.Permissions {
    public static var coder: ElevenLabs.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isString && [.string("all")].contains(json) { return .all(try String.coder.parse(json: json)) }
                if json.isArray { return .list(try JSON.Array(ElevenLabsContracts4.V1.ServiceAccounts.ApiKeys.Request.Create.Permissions.List.coder).parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .list(let value): try JSON.Array(ElevenLabsContracts4.V1.ServiceAccounts.ApiKeys.Request.Create.Permissions.List.coder).json(value)
                case .all(let value): try String.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension ElevenLabsContracts4.V1.ServiceAccounts.ApiKeys.Request.Create.Permissions {
    public enum List: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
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

extension ElevenLabsContracts4.V1.ServiceAccounts.ApiKeys.Request.Create {
    public enum Permissions: Hashable, Sendable, JSON.Coded {
        indirect case list([ElevenLabsContracts4.V1.ServiceAccounts.ApiKeys.Request.Create.Permissions.List])
        indirect case all(String)
        case other(JSON)
    }
}

extension ElevenLabsContracts4.V1.ServiceAccounts.ApiKeys.Request.Update.IsEnabled {
    public static var coder: ElevenLabs.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isString && [.string("no_update")].contains(json) { return .noUpdate(try String.coder.parse(json: json)) }
                if json.isBool { return .flag(try Bool.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .flag(let value): try Bool.coder.json(value)
                case .noUpdate(let value): try String.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension ElevenLabsContracts4.V1.ServiceAccounts.ApiKeys.Request.Update.Permissions.List {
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

extension ElevenLabsContracts4.V1.ServiceAccounts.ApiKeys.Request.Update.Permissions.Choice {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "all": .all
            case "no_update": .noUpdate
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .all: "all"
        case .noUpdate: "no_update"
        case .other(let value): value
        }
    }
}

extension ElevenLabsContracts4.V1.ServiceAccounts.ApiKeys.Request.Update.Permissions {
    public static var coder: ElevenLabs.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isString && [.string("all"), .string("no_update")].contains(json) {
                    return .choice(try ElevenLabsContracts4.V1.ServiceAccounts.ApiKeys.Request.Update.Permissions.Choice.coder.parse(json: json))
                }
                if json.isArray { return .list(try JSON.Array(ElevenLabsContracts4.V1.ServiceAccounts.ApiKeys.Request.Update.Permissions.List.coder).parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .list(let value): try JSON.Array(ElevenLabsContracts4.V1.ServiceAccounts.ApiKeys.Request.Update.Permissions.List.coder).json(value)
                case .choice(let value): try ElevenLabsContracts4.V1.ServiceAccounts.ApiKeys.Request.Update.Permissions.Choice.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension ElevenLabsContracts4.V1.ServiceAccounts.ApiKeys.Request.Update.Permissions {
    public enum List: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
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

extension ElevenLabsContracts4.V1.ServiceAccounts.ApiKeys.Request.Update.Permissions {
    public enum Choice: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case all
        case noUpdate
        case other(String)
    }
}

extension ElevenLabsContracts4.V1.ServiceAccounts.ApiKeys.Request.Update.CharacterLimit.Choice {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "clear": .clear
            case "no_update": .noUpdate
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .clear: "clear"
        case .noUpdate: "no_update"
        case .other(let value): value
        }
    }
}

extension ElevenLabsContracts4.V1.ServiceAccounts.ApiKeys.Request.Update.CharacterLimit {
    public static var coder: ElevenLabs.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isString && [.string("clear"), .string("no_update")].contains(json) {
                    return .choice(try ElevenLabsContracts4.V1.ServiceAccounts.ApiKeys.Request.Update.CharacterLimit.Choice.coder.parse(json: json))
                }
                if json.isNumber { return .integer(try Int64.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .integer(let value): try Int64.coder.json(value)
                case .choice(let value): try ElevenLabsContracts4.V1.ServiceAccounts.ApiKeys.Request.Update.CharacterLimit.Choice.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension ElevenLabsContracts4.V1.ServiceAccounts.ApiKeys.Request.Update.CharacterLimit {
    public enum Choice: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case clear
        case noUpdate
        case other(String)
    }
}

extension ElevenLabsContracts4.V1.ServiceAccounts.ApiKeys.Request.Update.AllowedIps.Choice {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "clear": .clear
            case "no_update": .noUpdate
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .clear: "clear"
        case .noUpdate: "no_update"
        case .other(let value): value
        }
    }
}

extension ElevenLabsContracts4.V1.ServiceAccounts.ApiKeys.Request.Update.AllowedIps {
    public static var coder: ElevenLabs.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isString && [.string("clear"), .string("no_update")].contains(json) {
                    return .choice(try ElevenLabsContracts4.V1.ServiceAccounts.ApiKeys.Request.Update.AllowedIps.Choice.coder.parse(json: json))
                }
                if json.isArray { return .list(try JSON.Array(String.coder).parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .list(let value): try JSON.Array(String.coder).json(value)
                case .choice(let value): try ElevenLabsContracts4.V1.ServiceAccounts.ApiKeys.Request.Update.AllowedIps.Choice.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension ElevenLabsContracts4.V1.ServiceAccounts.ApiKeys.Request.Update.AllowedIps {
    public enum Choice: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case clear
        case noUpdate
        case other(String)
    }
}

extension ElevenLabsContracts4.V1.ServiceAccounts.ApiKeys.Request.Update.ThirdPartyDisableAllowed.Choice {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "clear": .clear
            case "no_update": .noUpdate
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .clear: "clear"
        case .noUpdate: "no_update"
        case .other(let value): value
        }
    }
}

extension ElevenLabsContracts4.V1.ServiceAccounts.ApiKeys.Request.Update.ThirdPartyDisableAllowed {
    public static var coder: ElevenLabs.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isString && [.string("clear"), .string("no_update")].contains(json) {
                    return .choice(try ElevenLabsContracts4.V1.ServiceAccounts.ApiKeys.Request.Update.ThirdPartyDisableAllowed.Choice.coder.parse(json: json))
                }
                if json.isBool { return .flag(try Bool.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .flag(let value): try Bool.coder.json(value)
                case .choice(let value): try ElevenLabsContracts4.V1.ServiceAccounts.ApiKeys.Request.Update.ThirdPartyDisableAllowed.Choice.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension ElevenLabsContracts4.V1.ServiceAccounts.ApiKeys.Request.Update.ThirdPartyDisableAllowed {
    public enum Choice: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case clear
        case noUpdate
        case other(String)
    }
}

extension ElevenLabsContracts4.V1.ServiceAccounts.ApiKeys.Request.Update.TtsConcurrencyLimit.Choice {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "clear": .clear
            case "no_update": .noUpdate
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .clear: "clear"
        case .noUpdate: "no_update"
        case .other(let value): value
        }
    }
}

extension ElevenLabsContracts4.V1.ServiceAccounts.ApiKeys.Request.Update.TtsConcurrencyLimit {
    public static var coder: ElevenLabs.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isString && [.string("clear"), .string("no_update")].contains(json) {
                    return .choice(try ElevenLabsContracts4.V1.ServiceAccounts.ApiKeys.Request.Update.TtsConcurrencyLimit.Choice.coder.parse(json: json))
                }
                if json.isNumber { return .integer(try Int64.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .integer(let value): try Int64.coder.json(value)
                case .choice(let value): try ElevenLabsContracts4.V1.ServiceAccounts.ApiKeys.Request.Update.TtsConcurrencyLimit.Choice.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension ElevenLabsContracts4.V1.ServiceAccounts.ApiKeys.Request.Update.TtsConcurrencyLimit {
    public enum Choice: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case clear
        case noUpdate
        case other(String)
    }
}

extension ElevenLabsContracts4.V1.ServiceAccounts.ApiKeys.Request.Update.DubbingConcurrencyLimit.Choice {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "clear": .clear
            case "no_update": .noUpdate
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .clear: "clear"
        case .noUpdate: "no_update"
        case .other(let value): value
        }
    }
}

extension ElevenLabsContracts4.V1.ServiceAccounts.ApiKeys.Request.Update.DubbingConcurrencyLimit {
    public static var coder: ElevenLabs.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isString && [.string("clear"), .string("no_update")].contains(json) {
                    return .choice(try ElevenLabsContracts4.V1.ServiceAccounts.ApiKeys.Request.Update.DubbingConcurrencyLimit.Choice.coder.parse(json: json))
                }
                if json.isNumber { return .integer(try Int64.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .integer(let value): try Int64.coder.json(value)
                case .choice(let value): try ElevenLabsContracts4.V1.ServiceAccounts.ApiKeys.Request.Update.DubbingConcurrencyLimit.Choice.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension ElevenLabsContracts4.V1.ServiceAccounts.ApiKeys.Request.Update.DubbingConcurrencyLimit {
    public enum Choice: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case clear
        case noUpdate
        case other(String)
    }
}

extension ElevenLabsContracts4.V1.ServiceAccounts.ApiKeys.Request.Update.MusicConcurrencyLimit.Choice {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "clear": .clear
            case "no_update": .noUpdate
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .clear: "clear"
        case .noUpdate: "no_update"
        case .other(let value): value
        }
    }
}

extension ElevenLabsContracts4.V1.ServiceAccounts.ApiKeys.Request.Update.MusicConcurrencyLimit {
    public static var coder: ElevenLabs.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isString && [.string("clear"), .string("no_update")].contains(json) {
                    return .choice(try ElevenLabsContracts4.V1.ServiceAccounts.ApiKeys.Request.Update.MusicConcurrencyLimit.Choice.coder.parse(json: json))
                }
                if json.isNumber { return .integer(try Int64.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .integer(let value): try Int64.coder.json(value)
                case .choice(let value): try ElevenLabsContracts4.V1.ServiceAccounts.ApiKeys.Request.Update.MusicConcurrencyLimit.Choice.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension ElevenLabsContracts4.V1.ServiceAccounts.ApiKeys.Request.Update.MusicConcurrencyLimit {
    public enum Choice: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case clear
        case noUpdate
        case other(String)
    }
}

extension ElevenLabsContracts4.V1.ServiceAccounts.ApiKeys.Request.Update.ExpiresAtUnix.Choice {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "clear": .clear
            case "no_update": .noUpdate
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .clear: "clear"
        case .noUpdate: "no_update"
        case .other(let value): value
        }
    }
}

extension ElevenLabsContracts4.V1.ServiceAccounts.ApiKeys.Request.Update.ExpiresAtUnix {
    public static var coder: ElevenLabs.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isString && [.string("clear"), .string("no_update")].contains(json) {
                    return .choice(try ElevenLabsContracts4.V1.ServiceAccounts.ApiKeys.Request.Update.ExpiresAtUnix.Choice.coder.parse(json: json))
                }
                if json.isNumber { return .integer(try Int64.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .integer(let value): try Int64.coder.json(value)
                case .choice(let value): try ElevenLabsContracts4.V1.ServiceAccounts.ApiKeys.Request.Update.ExpiresAtUnix.Choice.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension ElevenLabsContracts4.V1.ServiceAccounts.ApiKeys.Request.Update.ExpiresAtUnix {
    public enum Choice: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case clear
        case noUpdate
        case other(String)
    }
}

extension ElevenLabsContracts4.V1.ServiceAccounts.ApiKeys.Request.Update {
    public enum IsEnabled: Hashable, Sendable, JSON.Coded {
        indirect case flag(Bool)
        indirect case noUpdate(String)
        case other(JSON)
    }
}

extension ElevenLabsContracts4.V1.ServiceAccounts.ApiKeys.Request.Update {
    public enum Permissions: Hashable, Sendable, JSON.Coded {
        indirect case list([ElevenLabsContracts4.V1.ServiceAccounts.ApiKeys.Request.Update.Permissions.List])
        indirect case choice(ElevenLabsContracts4.V1.ServiceAccounts.ApiKeys.Request.Update.Permissions.Choice)
        case other(JSON)
    }
}

extension ElevenLabsContracts4.V1.ServiceAccounts.ApiKeys.Request.Update {
    public enum CharacterLimit: Hashable, Sendable, JSON.Coded {
        indirect case integer(Int64)
        indirect case choice(ElevenLabsContracts4.V1.ServiceAccounts.ApiKeys.Request.Update.CharacterLimit.Choice)
        case other(JSON)
    }
}

extension ElevenLabsContracts4.V1.ServiceAccounts.ApiKeys.Request.Update {
    public enum AllowedIps: Hashable, Sendable, JSON.Coded {
        indirect case list([String])
        indirect case choice(ElevenLabsContracts4.V1.ServiceAccounts.ApiKeys.Request.Update.AllowedIps.Choice)
        case other(JSON)
    }
}

extension ElevenLabsContracts4.V1.ServiceAccounts.ApiKeys.Request.Update {
    public enum ThirdPartyDisableAllowed: Hashable, Sendable, JSON.Coded {
        indirect case flag(Bool)
        indirect case choice(ElevenLabsContracts4.V1.ServiceAccounts.ApiKeys.Request.Update.ThirdPartyDisableAllowed.Choice)
        case other(JSON)
    }
}

extension ElevenLabsContracts4.V1.ServiceAccounts.ApiKeys.Request.Update {
    public enum TtsConcurrencyLimit: Hashable, Sendable, JSON.Coded {
        indirect case integer(Int64)
        indirect case choice(ElevenLabsContracts4.V1.ServiceAccounts.ApiKeys.Request.Update.TtsConcurrencyLimit.Choice)
        case other(JSON)
    }
}

extension ElevenLabsContracts4.V1.ServiceAccounts.ApiKeys.Request.Update {
    public enum DubbingConcurrencyLimit: Hashable, Sendable, JSON.Coded {
        indirect case integer(Int64)
        indirect case choice(ElevenLabsContracts4.V1.ServiceAccounts.ApiKeys.Request.Update.DubbingConcurrencyLimit.Choice)
        case other(JSON)
    }
}

extension ElevenLabsContracts4.V1.ServiceAccounts.ApiKeys.Request.Update {
    public enum MusicConcurrencyLimit: Hashable, Sendable, JSON.Coded {
        indirect case integer(Int64)
        indirect case choice(ElevenLabsContracts4.V1.ServiceAccounts.ApiKeys.Request.Update.MusicConcurrencyLimit.Choice)
        case other(JSON)
    }
}

extension ElevenLabsContracts4.V1.ServiceAccounts.ApiKeys.Request.Update {
    public enum ExpiresAtUnix: Hashable, Sendable, JSON.Coded {
        indirect case integer(Int64)
        indirect case choice(ElevenLabsContracts4.V1.ServiceAccounts.ApiKeys.Request.Update.ExpiresAtUnix.Choice)
        case other(JSON)
    }
}
