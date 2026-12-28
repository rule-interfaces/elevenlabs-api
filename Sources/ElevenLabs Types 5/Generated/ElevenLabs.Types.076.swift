public import ElevenLabs_Types_1
public import ElevenLabs_Types_4
public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ReceptionAgentInfoResponse: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var createdAtUnix: Int64
        public var updatedAtUnix: Int64
        public var workspaceNow: ElevenLabs.WorkspaceNow
        public var businessName: String?
        public var businessCountry: String?
        public var businessDescription: String?
        public var timezone: String?
        public var currency: ElevenLabs.ReceptionAgentInfoResponse.Currency?
        public var operatingHours: ElevenLabs.WorkingHours?
        public var toolCallSound: ElevenLabs.ReceptionAgentInfoResponse.ToolCallSound?

        public init(
            id: String,
            createdAtUnix: Int64,
            updatedAtUnix: Int64,
            workspaceNow: ElevenLabs.WorkspaceNow,
            businessName: String? = nil,
            businessCountry: String? = nil,
            businessDescription: String? = nil,
            timezone: String? = nil,
            currency: ElevenLabs.ReceptionAgentInfoResponse.Currency? = nil,
            operatingHours: ElevenLabs.WorkingHours? = nil,
            toolCallSound: ElevenLabs.ReceptionAgentInfoResponse.ToolCallSound? = nil
        ) {
            self.id = id
            self.createdAtUnix = createdAtUnix
            self.updatedAtUnix = updatedAtUnix
            self.workspaceNow = workspaceNow
            self.businessName = businessName
            self.businessCountry = businessCountry
            self.businessDescription = businessDescription
            self.timezone = timezone
            self.currency = currency
            self.operatingHours = operatingHours
            self.toolCallSound = toolCallSound
        }
    }
}

extension ElevenLabs.ReceptionAgentInfoResponse.Currency {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "USD": .usd
            case "EUR": .eur
            case "GBP": .gbp
            case "PLN": .pln
            case "CAD": .cad
            case "AUD": .aud
            case "CHF": .chf
            case "SEK": .sek
            case "NOK": .nok
            case "DKK": .dkk
            case "ISK": .isk
            case "CZK": .czk
            case "HUF": .huf
            case "RON": .ron
            case "BGN": .bgn
            case "JPY": .jpy
            case "CNY": .cny
            case "TWD": .twd
            case "INR": .inr
            case "BRL": .brl
            case "MXN": .mxn
            case "KRW": .krw
            case "SGD": .sgd
            case "HKD": .hkd
            case "NZD": .nzd
            case "ZAR": .zar
            case "AED": .aed
            case "SAR": .sar
            case "QAR": .qar
            case "KWD": .kwd
            case "ILS": .ils
            case "TRY": .`try`
            case "THB": .thb
            case "IDR": .idr
            case "MYR": .myr
            case "PHP": .php
            case "VND": .vnd
            case "BDT": .bdt
            case "RUB": .rub
            case "UAH": .uah
            case "CLP": .clp
            case "COP": .cop
            case "ARS": .ars
            case "PEN": .pen
            case "EGP": .egp
            case "NGN": .ngn
            case "KES": .kes
            case "PKR": .pkr
            case "GEL": .gel
            case "UYU": .uyu
            case "CRC": .crc
            case "GTQ": .gtq
            case "BOB": .bob
            case "PYG": .pyg
            case "MAD": .mad
            case "JOD": .jod
            case "BHD": .bhd
            case "OMR": .omr
            case "ZMW": .zmw
            case "MKD": .mkd
            case "NPR": .npr
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .usd: "USD"
        case .eur: "EUR"
        case .gbp: "GBP"
        case .pln: "PLN"
        case .cad: "CAD"
        case .aud: "AUD"
        case .chf: "CHF"
        case .sek: "SEK"
        case .nok: "NOK"
        case .dkk: "DKK"
        case .isk: "ISK"
        case .czk: "CZK"
        case .huf: "HUF"
        case .ron: "RON"
        case .bgn: "BGN"
        case .jpy: "JPY"
        case .cny: "CNY"
        case .twd: "TWD"
        case .inr: "INR"
        case .brl: "BRL"
        case .mxn: "MXN"
        case .krw: "KRW"
        case .sgd: "SGD"
        case .hkd: "HKD"
        case .nzd: "NZD"
        case .zar: "ZAR"
        case .aed: "AED"
        case .sar: "SAR"
        case .qar: "QAR"
        case .kwd: "KWD"
        case .ils: "ILS"
        case .`try`: "TRY"
        case .thb: "THB"
        case .idr: "IDR"
        case .myr: "MYR"
        case .php: "PHP"
        case .vnd: "VND"
        case .bdt: "BDT"
        case .rub: "RUB"
        case .uah: "UAH"
        case .clp: "CLP"
        case .cop: "COP"
        case .ars: "ARS"
        case .pen: "PEN"
        case .egp: "EGP"
        case .ngn: "NGN"
        case .kes: "KES"
        case .pkr: "PKR"
        case .gel: "GEL"
        case .uyu: "UYU"
        case .crc: "CRC"
        case .gtq: "GTQ"
        case .bob: "BOB"
        case .pyg: "PYG"
        case .mad: "MAD"
        case .jod: "JOD"
        case .bhd: "BHD"
        case .omr: "OMR"
        case .zmw: "ZMW"
        case .mkd: "MKD"
        case .npr: "NPR"
        case .other(let value): value
        }
    }
}

extension ElevenLabs.ReceptionAgentInfoResponse.ToolCallSound {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "typing": .typing
            case "elevator1": .elevator1
            case "elevator2": .elevator2
            case "elevator3": .elevator3
            case "elevator4": .elevator4
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .typing: "typing"
        case .elevator1: "elevator1"
        case .elevator2: "elevator2"
        case .elevator3: "elevator3"
        case .elevator4: "elevator4"
        case .other(let value): value
        }
    }
}

extension ElevenLabs.ReceptionAgentInfoResponse {
    public enum Currency: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case usd
        case eur
        case gbp
        case pln
        case cad
        case aud
        case chf
        case sek
        case nok
        case dkk
        case isk
        case czk
        case huf
        case ron
        case bgn
        case jpy
        case cny
        case twd
        case inr
        case brl
        case mxn
        case krw
        case sgd
        case hkd
        case nzd
        case zar
        case aed
        case sar
        case qar
        case kwd
        case ils
        case `try`
        case thb
        case idr
        case myr
        case php
        case vnd
        case bdt
        case rub
        case uah
        case clp
        case cop
        case ars
        case pen
        case egp
        case ngn
        case kes
        case pkr
        case gel
        case uyu
        case crc
        case gtq
        case bob
        case pyg
        case mad
        case jod
        case bhd
        case omr
        case zmw
        case mkd
        case npr
        case other(String)
    }
}

extension ElevenLabs.ReceptionAgentInfoResponse {
    public enum ToolCallSound: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case typing
        case elevator1
        case elevator2
        case elevator3
        case elevator4
        case other(String)
    }
}
