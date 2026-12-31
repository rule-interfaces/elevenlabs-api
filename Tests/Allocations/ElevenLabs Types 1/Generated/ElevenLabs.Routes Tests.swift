#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import Byte
    import ElevenLabs_Types_1
    import Form
    import JSON
    import Testing

    extension Allocations {
        @Test
        func `Routes 1`() {
            Self.record("ElevenLabs.Encoded.Fields.shape", expected: 1) { Benchmark.consume(ElevenLabs.Encoded<Swift.Int64>.fields.shape) }
            do {
                var node = Form.Node.empty
                Self.record("ElevenLabs.Encoded.Fields.serialize(_:into:)", expected: 1) {
                    do { Benchmark.consume(try ElevenLabs.Encoded<Swift.Int64>.fields.serialize(ElevenLabs.Encoded(1), into: &node)) } catch {}
                }
            }
            do {
                let bytes = [Byte](utf8: "1")
                let coder = ElevenLabs.Alternatives<Swift.Int64>(read: { _ in 1 }, write: { _ in JSON.null })
                Self.record("ElevenLabs.Alternatives.parse(_:)", expected: 0) {
                    let span = bytes.span
                    var events = JSON.Span.Stream(span)
                    do { Benchmark.consume(try coder.parse(&events)) } catch {}
                }
            }
            do {
                let coder = ElevenLabs.Alternatives<Swift.Int64>(read: { _ in 1 }, write: { _ in JSON.null })
                let value = Swift.Int64(1)
                var buffer = ElevenLabs.Alternatives<Swift.Int64>.Buffer()
                buffer.reserveCapacity(64)
                Self.record("ElevenLabs.Alternatives.serialize(_:into:)", expected: 0) { do { Benchmark.consume(try coder.serialize(value, into: &buffer)) } catch {} }
            }
            Self.record("ElevenLabs.Indirect.init(_:)", expected: 1) { Benchmark.consume(ElevenLabs.Indirect<Swift.Int64>(1)) }
            do {
                let bytes = [Byte](utf8: "1")
                Self.record("ElevenLabs.Indirect.Codec.parse(_:)", expected: 1) {
                    let span = bytes.span
                    var events = JSON.Span.Stream(span)
                    do { Benchmark.consume(try ElevenLabs.Indirect<Swift.Int64>.coder.parse(&events)) } catch {}
                }
            }
            do {
                let coder = ElevenLabs.Indirect<Swift.Int64>.coder
                let value = ElevenLabs.Indirect<Swift.Int64>(1)
                var buffer = ElevenLabs.Indirect<Swift.Int64>.Codec.Buffer()
                buffer.reserveCapacity(64)
                Self.record("ElevenLabs.Indirect.Codec.serialize(_:into:)", expected: 0) { do { Benchmark.consume(try coder.serialize(value, into: &buffer)) } catch {} }
            }
        }
    }
#endif
