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
    public struct ReceptionAssetResource: Hashable, Sendable, JSON.Coded {
        public var name: String
        public var id: String
        public var groups: [ElevenLabs.ReceptionGroupMembership]?
        public var ungroupedRank: Int64?
        public var description: String?
        public var isActive: Bool?
        public var availableHours: ElevenLabs.WorkingHours?
        public var photoUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>?
        public var locationId: String?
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
            availableHours: ElevenLabs.WorkingHours? = nil,
            photoUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
            locationId: String? = nil,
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
            self.availableHours = availableHours
            self.photoUrl = photoUrl
            self.locationId = locationId
            self.customerFacingName = customerFacingName
            self.createdAtUnix = createdAtUnix
            self.updatedAtUnix = updatedAtUnix
        }
    }
}
