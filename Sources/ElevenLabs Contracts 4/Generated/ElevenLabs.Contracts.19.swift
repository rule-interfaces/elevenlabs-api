public import ElevenLabs_Types
public import ElevenLabs_Types_5
public import Form
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
import JSON

extension ElevenLabsContracts4.V1.Workspace {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct AuditLogs: AuditLogs.Interface, Sendable {
        public protocol Interface {
            func list(_ query: ElevenLabsContracts4.V1.Workspace.AuditLogs.Request.ListQuery) async throws(ElevenLabs.Failure) -> ElevenLabs.WorkspaceAuditLogsPageResponse
        }
    }
}

extension ElevenLabsContracts4.V1.Workspace.AuditLogs: HTTP.Interface {}

extension ElevenLabsContracts4.V1.Workspace.AuditLogs.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/workspace/audit-logs"
        HTTP.Query.form(ElevenLabsContracts4.V1.Workspace.AuditLogs.Request.ListQuery.self)
    }
}

extension ElevenLabsContracts4.V1.Workspace.AuditLogs {
    public enum Request {}
}

extension ElevenLabsContracts4.V1.Workspace.AuditLogs.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var limit: Int64?
        public var cursor: String?
        public var timeFromUnixMs: Int64?
        public var timeToUnixMs: Int64?
        public var actorUid: String?
        public var className: ElevenLabsContracts4.V1.Workspace.AuditLogs.Request.ListQuery.ClassName?
        public var activityName: ElevenLabsContracts4.V1.Workspace.AuditLogs.Request.ListQuery.ActivityName?

        public init(
            limit: Int64? = nil,
            cursor: String? = nil,
            timeFromUnixMs: Int64? = nil,
            timeToUnixMs: Int64? = nil,
            actorUid: String? = nil,
            className: ElevenLabsContracts4.V1.Workspace.AuditLogs.Request.ListQuery.ClassName? = nil,
            activityName: ElevenLabsContracts4.V1.Workspace.AuditLogs.Request.ListQuery.ActivityName? = nil
        ) {
            self.limit = limit
            self.cursor = cursor
            self.timeFromUnixMs = timeFromUnixMs
            self.timeToUnixMs = timeToUnixMs
            self.actorUid = actorUid
            self.className = className
            self.activityName = activityName
        }
    }
}

extension ElevenLabsContracts4.V1.Workspace.AuditLogs.Request.ListQuery.ClassName {
    public var description: String { rawValue }
}

extension ElevenLabsContracts4.V1.Workspace.AuditLogs.Request.ListQuery.ActivityName {
    public var description: String { rawValue }
}

extension ElevenLabsContracts4.V1.Workspace.AuditLogs.Request.ListQuery {
    public enum ClassName: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case accountChange = "Account Change"
        case authentication = "Authentication"
        case entityManagement = "Entity Management"
        case userAccessManagement = "User Access Management"
        case groupManagement = "Group Management"
    }
}

extension ElevenLabsContracts4.V1.Workspace.AuditLogs.Request.ListQuery {
    public enum ActivityName: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case accountSecurityChange = "Account Security Change"
        case agentsUserDeleted = "Agents User Deleted"
        case agentsUserExported = "Agents User Exported"
        case agentsUserMemoryEntityDeleted = "Agents User Memory Entity Deleted"
        case agentsUserMemoryErased = "Agents User Memory Erased"
        case agentsUserMemoryExported = "Agents User Memory Exported"
        case agentsUserMemoryFactDeleted = "Agents User Memory Fact Deleted"
        case agentsUserMemoryViewed = "Agents User Memory Viewed"
        case agentsUserPropertiesReordered = "Agents User Properties Reordered"
        case agentsUserPropertyArchived = "Agents User Property Archived"
        case agentsUserPropertyCreated = "Agents User Property Created"
        case agentsUserPropertyUnarchived = "Agents User Property Unarchived"
        case agentsUserPropertyUpdated = "Agents User Property Updated"
        case apiKeyCreation = "API Key Creation"
        case apiKeyDeletion = "API Key Deletion"
        case apiKeyManagement = "API Key Management"
        case apiKeyUpdate = "API Key Update"
        case architectMemberSpendLimitsUpdate = "Architect Member Spend Limits Update"
        case authConnectionCreation = "Auth Connection Creation"
        case authConnectionDeletion = "Auth Connection Deletion"
        case authConnectionManagement = "Auth Connection Management"
        case authConnectionUpdate = "Auth Connection Update"
        case billingManagement = "Billing Management"
        case childWorkspaceResourceOverride = "Child Workspace Resource Override"
        case contentGenerationTermsUpdate = "Content Generation Terms Update"
        case createWorkspaceCustomRole = "Create workspace custom role"
        case customAuthTokenCreated = "Custom Auth Token Created"
        case dataExportRequest = "Data Export Request"
        case deleteScribeMeeting = "Delete Scribe meeting"
        case deleteWorkspaceCustomRole = "Delete workspace custom role"
        case domainVerificationAddition = "Domain Verification Addition"
        case domainVerificationManagement = "Domain Verification Management"
        case domainVerificationRemoval = "Domain Verification Removal"
        case domainVerificationStatusUpdate = "Domain Verification Status Update"
        case elevenAiAccountCreated = "ElevenAI Account Created"
        case elevenAiMeetingAccessUpdated = "ElevenAI Meeting Access Updated"
        case elevenAiMeetingAutoShared = "ElevenAI Meeting Auto Shared"
        case elevenAiMeetingPublished = "ElevenAI Meeting Published"
        case elevenAiMeetingShareLinkRotated = "ElevenAI Meeting Share Link Rotated"
        case elevenAiMeetingUnpublished = "ElevenAI Meeting Unpublished"
        case encryptionKeyDeleted = "Encryption Key Deleted"
        case encryptionKeyPaused = "Encryption Key Paused"
        case encryptionKeyRegistered = "Encryption Key Registered"
        case encryptionKeyUnpaused = "Encryption Key Unpaused"
        case enterpriseCopyingToggle = "Enterprise Copying Toggle"
        case giftCreditCodeApplied = "Gift Credit Code Applied"
        case groupCreation = "Group Creation"
        case groupDeletion = "Group Deletion"
        case groupManagement = "Group Management"
        case groupMemberAddition = "Group Member Addition"
        case groupMemberRemoval = "Group Member Removal"
        case groupToBillingGroupConversion = "Group to Billing Group Conversion"
        case groupUpdate = "Group Update"
        case identityProviderUpdate = "Identity Provider Update"
        case influencerCodeApplied = "Influencer Code Applied"
        case inAppTermAcceptance = "In-App Term Acceptance"
        case logon = "Logon"
        case mfaFactorEnrollment = "MFA Factor Enrollment"
        case mfaFactorEnrollmentRevertedUnverified = "MFA Factor Enrollment Reverted (unverified)"
        case mfaFactorRemoval = "MFA Factor Removal"
        case mfaRemovalViaBackupCode = "MFA Removal via Backup Code"
        case modelApprovalsUpdate = "Model Approvals Update"
        case notificationPreferenceCreation = "Notification Preference Creation"
        case notificationPreferenceDeletion = "Notification Preference Deletion"
        case notificationPreferenceManagement = "Notification Preference Management"
        case notificationPreferenceUpdate = "Notification Preference Update"
        case oAuthAppAuthorizationGrant = "OAuth App Authorization Grant"
        case oAuthAppAuthorizationManagement = "OAuth App Authorization Management"
        case oAuthAppAuthorizationRevocation = "OAuth App Authorization Revocation"
        case passwordResetEmailRequest = "Password Reset Email Request"
        case passwordResetLinkGeneration = "Password Reset Link Generation"
        case reportingWorkspaceSsoInheritanceUpdate = "Reporting Workspace SSO Inheritance Update"
        case resourceAccessGranted = "Resource Access Granted"
        case resourceAccessManagement = "Resource Access Management"
        case resourceAccessRevoked = "Resource Access Revoked"
        case resourceCopiedToWorkspace = "Resource Copied to Workspace"
        case resourceLocatorCreation = "Resource Locator Creation"
        case resourceLocatorDeletion = "Resource Locator Deletion"
        case resourceLocatorManagement = "Resource Locator Management"
        case resourceLocatorUpdate = "Resource Locator Update"
        case resourceOwnershipTransferred = "Resource Ownership Transferred"
        case scimGroupCreation = "SCIM Group Creation"
        case scimGroupDeletion = "SCIM Group Deletion"
        case scimGroupManagement = "SCIM Group Management"
        case scimGroupUpdate = "SCIM Group Update"
        case scimProvisioningSeatTypeUpdated = "SCIM Provisioning Seat Type Updated"
        case scimTokenDeleted = "SCIM Token Deleted"
        case scimTokenGenerated = "SCIM Token Generated"
        case scimTokenManagement = "SCIM Token Management"
        case scimTokenRotated = "SCIM Token Rotated"
        case scimUserCreation = "SCIM User Creation"
        case scimUserDeletion = "SCIM User Deletion"
        case scimUserManagement = "SCIM User Management"
        case scimUserUpdate = "SCIM User Update"
        case sensitiveActionVerification = "Sensitive Action Verification"
        case serviceAccountCreation = "Service Account Creation"
        case serviceAccountDeletion = "Service Account Deletion"
        case serviceAccountManagement = "Service Account Management"
        case serviceAccountUpdate = "Service Account Update"
        case sharedSsoSiblingWorkspacesUpdate = "Shared SSO Sibling Workspaces Update"
        case signInRequestApproval = "Sign-In Request Approval"
        case signInRequestDecline = "Sign-In Request Decline"
        case smbFreeTrialActivation = "SMB Free Trial Activation"
        case smbResellerSubscriptionLifecycle = "SMB Reseller Subscription Lifecycle"
        case smbResellerTierAssignment = "SMB Reseller Tier Assignment"
        case smbResellerTierChange = "SMB Reseller Tier Change"
        case ssoManagement = "SSO Management"
        case ssoProviderConfiguration = "SSO Provider Configuration"
        case ssoProviderRemoval = "SSO Provider Removal"
        case updateWorkspaceCustomRole = "Update workspace custom role"
        case userApiKeyCreation = "User API Key Creation"
        case userApiKeyDeletion = "User API Key Deletion"
        case userApiKeyManagement = "User API Key Management"
        case userApiKeyUpdate = "User API Key Update"
        case userAutoProvisioningDisabled = "User Auto-Provisioning Disabled"
        case userAutoProvisioningEnabled = "User Auto-Provisioning Enabled"
        case userCreation = "User Creation"
        case userMetadataUpdate = "User Metadata Update"
        case userSelfDeletion = "User Self-Deletion"
        case userSharingPreferencesUpdate = "User Sharing Preferences Update"
        case userSharingPreferencesUpdateAdmin = "User Sharing Preferences Update (Admin)"
        case webhookCreation = "Webhook Creation"
        case webhookDeletion = "Webhook Deletion"
        case webhookManagement = "Webhook Management"
        case webhookUpdate = "Webhook Update"
        case workloadIdentityFederationAssignmentCreation = "Workload Identity Federation Assignment Creation"
        case workloadIdentityFederationAssignmentDeletion = "Workload Identity Federation Assignment Deletion"
        case workloadIdentityFederationAssignmentManagement = "Workload Identity Federation Assignment Management"
        case workloadIdentityFederationPoolCreation = "Workload Identity Federation Pool Creation"
        case workloadIdentityFederationPoolDeletion = "Workload Identity Federation Pool Deletion"
        case workloadIdentityFederationPoolManagement = "Workload Identity Federation Pool Management"
        case workloadIdentityFederationPoolUpdate = "Workload Identity Federation Pool Update"
        case workloadIdentityFederationTokenExchange = "Workload Identity Federation Token Exchange"
        case workspaceCreation = "Workspace Creation"
        case workspaceDeletion = "Workspace Deletion"
        case workspaceDeletionCancellation = "Workspace Deletion Cancellation"
        case workspaceInvitationAccepted = "Workspace Invitation Accepted"
        case workspaceInvitationDeclined = "Workspace Invitation Declined"
        case workspaceInvitationManagement = "Workspace Invitation Management"
        case workspaceInvitationReminderSent = "Workspace Invitation Reminder Sent"
        case workspaceInvitationRevoked = "Workspace Invitation Revoked"
        case workspaceInvitationSent = "Workspace Invitation Sent"
        case workspaceMemberRemoval = "Workspace Member Removal"
        case workspaceMemberResourceTransfer = "Workspace Member Resource Transfer"
        case workspaceMemberUpdate = "Workspace Member Update"
        case workspaceMemberUsageLimitUpdate = "Workspace Member Usage Limit Update"
        case workspaceMetadataUpdate = "Workspace Metadata Update"
        case workspaceOwnershipTransfer = "Workspace Ownership Transfer"
        case workspaceSignIn = "Workspace Sign-In"
    }
}
