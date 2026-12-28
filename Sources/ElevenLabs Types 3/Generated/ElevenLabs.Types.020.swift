public import ElevenLabs_Types_1
public import ElevenLabs_Types_2
public import JSON

extension ElevenLabs {
    public enum ExportOptions: Hashable, Sendable, JSON.Coded {
        indirect case segmentedJsonExportOptions(ElevenLabs.SegmentedJsonExportOptions)
        indirect case docxExportOptions(ElevenLabs.DocxExportOptions)
        indirect case pdfExportOptions(ElevenLabs.PdfExportOptions)
        indirect case txtExportOptions(ElevenLabs.TxtExportOptions)
        indirect case htmlExportOptions(ElevenLabs.HtmlExportOptions)
        indirect case srtExportOptions(ElevenLabs.SrtExportOptions)
        case other(JSON)
    }
}

extension ElevenLabs.ExportOptions {
    public static var coder: ElevenLabs.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["format"] == .string("segmented_json") { return .segmentedJsonExportOptions(try ElevenLabs.SegmentedJsonExportOptions.coder.parse(json: json)) }
                if json.isObject && json["format"] == .string("docx") { return .docxExportOptions(try ElevenLabs.DocxExportOptions.coder.parse(json: json)) }
                if json.isObject && json["format"] == .string("pdf") { return .pdfExportOptions(try ElevenLabs.PdfExportOptions.coder.parse(json: json)) }
                if json.isObject && json["format"] == .string("txt") { return .txtExportOptions(try ElevenLabs.TxtExportOptions.coder.parse(json: json)) }
                if json.isObject && json["format"] == .string("html") { return .htmlExportOptions(try ElevenLabs.HtmlExportOptions.coder.parse(json: json)) }
                if json.isObject && json["format"] == .string("srt") { return .srtExportOptions(try ElevenLabs.SrtExportOptions.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .segmentedJsonExportOptions(let value): try ElevenLabs.SegmentedJsonExportOptions.coder.json(value)
                case .docxExportOptions(let value): try ElevenLabs.DocxExportOptions.coder.json(value)
                case .pdfExportOptions(let value): try ElevenLabs.PdfExportOptions.coder.json(value)
                case .txtExportOptions(let value): try ElevenLabs.TxtExportOptions.coder.json(value)
                case .htmlExportOptions(let value): try ElevenLabs.HtmlExportOptions.coder.json(value)
                case .srtExportOptions(let value): try ElevenLabs.SrtExportOptions.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
