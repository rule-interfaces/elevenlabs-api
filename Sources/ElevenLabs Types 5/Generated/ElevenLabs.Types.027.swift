import Coder_Macros
public import ElevenLabs_Types_1
public import ElevenLabs_Types_2
public import ElevenLabs_Types_4
public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct WhatsAppTemplateHeaderComponentParams: Hashable, Sendable, JSON.Coded {
        @Absent(ElevenLabs.WhatsAppTemplateHeaderComponentParams.TypeValue.header)
        public let type: ElevenLabs.WhatsAppTemplateHeaderComponentParams.TypeValue
        public var parameters: [ElevenLabs.WhatsAppTemplateHeaderComponentParams.Parameters]

        public init(parameters: [ElevenLabs.WhatsAppTemplateHeaderComponentParams.Parameters]) {
            self.parameters = parameters
            self.type = .header
        }

        private init(type: ElevenLabs.WhatsAppTemplateHeaderComponentParams.TypeValue, parameters: [ElevenLabs.WhatsAppTemplateHeaderComponentParams.Parameters]) {
            self.type = type
            self.parameters = parameters
        }
    }
}

extension ElevenLabs.WhatsAppTemplateHeaderComponentParams.TypeValue {
    public var description: String { rawValue }
}

extension ElevenLabs.WhatsAppTemplateHeaderComponentParams.Parameters {
    public static var coder: ElevenLabs.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["type"] == .string("text") { return .whatsAppTemplateTextParam(try ElevenLabs.WhatsAppTemplateTextParam.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("image") { return .whatsAppTemplateImageParam(try ElevenLabs.WhatsAppTemplateImageParam.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("document") { return .whatsAppTemplateDocumentParam(try ElevenLabs.WhatsAppTemplateDocumentParam.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("location") { return .whatsAppTemplateLocationParam(try ElevenLabs.WhatsAppTemplateLocationParam.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .whatsAppTemplateTextParam(let value): try ElevenLabs.WhatsAppTemplateTextParam.coder.json(value)
                case .whatsAppTemplateImageParam(let value): try ElevenLabs.WhatsAppTemplateImageParam.coder.json(value)
                case .whatsAppTemplateDocumentParam(let value): try ElevenLabs.WhatsAppTemplateDocumentParam.coder.json(value)
                case .whatsAppTemplateLocationParam(let value): try ElevenLabs.WhatsAppTemplateLocationParam.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension ElevenLabs.WhatsAppTemplateHeaderComponentParams {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case header
    }
}

extension ElevenLabs.WhatsAppTemplateHeaderComponentParams {
    public enum Parameters: Hashable, Sendable, JSON.Coded {
        indirect case whatsAppTemplateTextParam(ElevenLabs.WhatsAppTemplateTextParam)
        indirect case whatsAppTemplateImageParam(ElevenLabs.WhatsAppTemplateImageParam)
        indirect case whatsAppTemplateDocumentParam(ElevenLabs.WhatsAppTemplateDocumentParam)
        indirect case whatsAppTemplateLocationParam(ElevenLabs.WhatsAppTemplateLocationParam)
        case other(JSON)
    }
}
