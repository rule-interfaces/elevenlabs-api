public import ElevenLabs_Types_1
public import ElevenLabs_Types_3
public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UserResponseModel: Hashable, Sendable, JSON.Coded {
        public var userId: String
        public var workspaceId: String
        public var subscription: ElevenLabs.SubscriptionResponseModel
        public var isNewUser: Bool
        public var canUseDelayedPaymentMethods: Bool
        public var isOnboardingCompleted: Bool
        public var isOnboardingChecklistCompleted: Bool
        public var email: String
        public var createdAt: Int64
        public var seatType: ElevenLabs.UserResponseModel.SeatType
        public var showComplianceTerms: Bool?
        public var firstName: String?
        public var picture: String?
        public var isApiKeyHashed: Bool?
        public var xiApiKeyPreview: String?
        public var referralLinkCode: String?
        public var partnerstackPartnerDefaultLink: String?

        public init(
            userId: String,
            workspaceId: String,
            subscription: ElevenLabs.SubscriptionResponseModel,
            isNewUser: Bool,
            canUseDelayedPaymentMethods: Bool,
            isOnboardingCompleted: Bool,
            isOnboardingChecklistCompleted: Bool,
            email: String,
            createdAt: Int64,
            seatType: ElevenLabs.UserResponseModel.SeatType,
            showComplianceTerms: Bool? = nil,
            firstName: String? = nil,
            picture: String? = nil,
            isApiKeyHashed: Bool? = nil,
            xiApiKeyPreview: String? = nil,
            referralLinkCode: String? = nil,
            partnerstackPartnerDefaultLink: String? = nil
        ) {
            self.userId = userId
            self.workspaceId = workspaceId
            self.subscription = subscription
            self.isNewUser = isNewUser
            self.canUseDelayedPaymentMethods = canUseDelayedPaymentMethods
            self.isOnboardingCompleted = isOnboardingCompleted
            self.isOnboardingChecklistCompleted = isOnboardingChecklistCompleted
            self.email = email
            self.createdAt = createdAt
            self.seatType = seatType
            self.showComplianceTerms = showComplianceTerms
            self.firstName = firstName
            self.picture = picture
            self.isApiKeyHashed = isApiKeyHashed
            self.xiApiKeyPreview = xiApiKeyPreview
            self.referralLinkCode = referralLinkCode
            self.partnerstackPartnerDefaultLink = partnerstackPartnerDefaultLink
        }
    }
}

extension ElevenLabs.UserResponseModel.SeatType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "workspace_admin": .workspaceAdmin
            case "workspace_member": .workspaceMember
            case "workspace_lite_member": .workspaceLiteMember
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .workspaceAdmin: "workspace_admin"
        case .workspaceMember: "workspace_member"
        case .workspaceLiteMember: "workspace_lite_member"
        case .other(let value): value
        }
    }
}

extension ElevenLabs.UserResponseModel {
    public enum SeatType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case workspaceAdmin
        case workspaceMember
        case workspaceLiteMember
        case other(String)
    }
}
