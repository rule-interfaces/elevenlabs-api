public import Coder
public import ElevenLabs_Types_1
public import ElevenLabs_Types_2
public import ElevenLabs_Types_4
public import IETF_RFC_3986
public import JSON
import JSON_IETF_RFC_3986
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ReceptionStaffResource: Hashable, Sendable, JSON.Coded {
        public var name: String
        public var id: String
        public var groups: [ElevenLabs.ReceptionGroupMembership]?
        public var ungroupedRank: Int64?
        public var description: String?
        public var isActive: Bool?
        public var email: String?
        public var phone: String?
        public var smsNotificationsOptedIn: Bool?
        public var photoUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>?
        public var locationId: String?
        public var workingHours: ElevenLabs.WorkingHours?
        public var displayOnBookingPage: Bool?
        public var customerFacingName: String?
        public var createdAtUnix: Int64?
        public var updatedAtUnix: Int64?

        public init(
            name: String,
            id: String,
            groups: [ElevenLabs.ReceptionGroupMembership]? = nil,
            ungroupedRank: Int64? = nil,
            description: String? = nil,
            isActive: Bool? = nil,
            email: String? = nil,
            phone: String? = nil,
            smsNotificationsOptedIn: Bool? = nil,
            photoUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
            locationId: String? = nil,
            workingHours: ElevenLabs.WorkingHours? = nil,
            displayOnBookingPage: Bool? = nil,
            customerFacingName: String? = nil,
            createdAtUnix: Int64? = nil,
            updatedAtUnix: Int64? = nil
        ) {
            self.name = name
            self.id = id
            self.groups = groups
            self.ungroupedRank = ungroupedRank
            self.description = description
            self.isActive = isActive
            self.email = email
            self.phone = phone
            self.smsNotificationsOptedIn = smsNotificationsOptedIn
            self.photoUrl = photoUrl
            self.locationId = locationId
            self.workingHours = workingHours
            self.displayOnBookingPage = displayOnBookingPage
            self.customerFacingName = customerFacingName
            self.createdAtUnix = createdAtUnix
            self.updatedAtUnix = updatedAtUnix
        }
    }
}
