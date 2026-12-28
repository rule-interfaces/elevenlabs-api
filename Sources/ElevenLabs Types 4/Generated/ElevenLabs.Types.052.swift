import Coder_Macros
public import ElevenLabs_Types_1
public import ElevenLabs_Types_2
public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct WhatsAppTemplateDocumentParam: Hashable, Sendable, JSON.Coded {
        @Absent(ElevenLabs.WhatsAppTemplateDocumentParam.TypeValue.document)
        public let type: ElevenLabs.WhatsAppTemplateDocumentParam.TypeValue
        public var document: ElevenLabs.WhatsAppTemplateDocumentParamDetails

        public init(document: ElevenLabs.WhatsAppTemplateDocumentParamDetails) {
            self.document = document
            self.type = .document
        }

        private init(type: ElevenLabs.WhatsAppTemplateDocumentParam.TypeValue, document: ElevenLabs.WhatsAppTemplateDocumentParamDetails) {
            self.type = type
            self.document = document
        }
    }
}

extension ElevenLabs.WhatsAppTemplateDocumentParam.TypeValue {
    public var description: String { rawValue }
}

extension ElevenLabs.WhatsAppTemplateDocumentParam {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case document
    }
}
