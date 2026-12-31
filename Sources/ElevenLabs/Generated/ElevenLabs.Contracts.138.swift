public import Coder
public import ElevenLabs_Calls_1
import ElevenLabs_Contracts_5
public import ElevenLabs_Types_2
public import ElevenLabs_Types_4
public import ElevenLabs_Types_5
public import IETF_RFC_3986

extension ElevenLabs.Path.V1.Reception {
    public struct Staff: Sendable {
        package let contract: ElevenLabsContracts.API
    }
}

extension ElevenLabs.Path.V1.Reception {
    public var staff: ElevenLabs.Path.V1.Reception.Staff { .init(contract: contract) }
}

extension ElevenLabs.Path.V1.Reception.Staff {
    public func list(xiWorkspaceId: String) async throws(ElevenLabs.Failure) -> [ElevenLabs.ReceptionStaffResource] {
        try await self.contract.v1.reception.staff.list(ElevenLabsContracts5.V1.Reception.Staff.Request.ListHeaders(xiWorkspaceId: xiWorkspaceId))
    }

    public func create(
        name: String,
        xiWorkspaceId: String,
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
        customerFacingName: String? = nil
    ) async throws(ElevenLabs.Failure) -> ElevenLabs.ReceptionStaffResource {
        try await self.contract.v1.reception.staff.create(
            ElevenLabsContracts5.V1.Reception.Staff.Request.CreateHeaders(xiWorkspaceId: xiWorkspaceId),
            ElevenLabsContracts5.V1.Reception.Staff.Request.Create(
                name: name,
                groups: groups,
                ungroupedRank: ungroupedRank,
                description: description,
                isActive: isActive,
                email: email,
                phone: phone,
                smsNotificationsOptedIn: smsNotificationsOptedIn,
                photoUrl: photoUrl,
                locationId: locationId,
                workingHours: workingHours,
                displayOnBookingPage: displayOnBookingPage,
                customerFacingName: customerFacingName
            )
        )
    }
}
