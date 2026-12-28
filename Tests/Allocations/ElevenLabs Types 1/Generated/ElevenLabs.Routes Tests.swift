#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import Byte
    import ElevenLabs_Types_1
    import JSON
    import Testing

    extension Allocations {
        @Test
        func `Routes 1`() {
            Self.record("ElevenLabs.Encoded.Fields.shape", expected: 1) { Benchmark.consume(ElevenLabs.Encoded<Swift.Int64>.fields.shape) }
            Self.record("ElevenLabs.Indirect.init(_:)", expected: 1) { Benchmark.consume(ElevenLabs.Indirect<Swift.Int64>(1)) }
            do {
                let bytes = [Byte](utf8: "1")
                Self.record("ElevenLabs.Indirect.Codec.parse(_:)", expected: 1) {
                    let span = bytes.span
                    var events = JSON.Span.Stream(span)
                    do { Benchmark.consume(try ElevenLabs.Indirect<Swift.Int64>.coder.parse(&events)) } catch {}
                }
            }
        }
    }
#endif
