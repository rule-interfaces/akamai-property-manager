#if (os(macOS) || os(Linux)) && !DEBUG
    import Akamai_PropertyManager_Types
    import Benchmark
    import Byte
    import JSON
    import Testing

    extension Allocations {
        static func parse(_ text: [Byte], with codec: Akamai.PropertyManager.Alternatives<Akamai.PropertyManager.PatchOperation>) {
            let span = text.span
            var stream = JSON.Span.Stream(span)
            do throws(JSON.Error) {
                Benchmark.consume(try codec.parse(&stream))
            } catch {}
        }

        @Test
        func `The codec of a choice reads the value it is given`() {
            let text = [Byte](utf8: "1")
            let codec = Akamai.PropertyManager.PatchOperation.coder
            Self.record("Akamai.PropertyManager.Alternatives.parse(_:)", expected: 1) {
                Self.parse(text, with: codec)
            }
        }
    }
#endif
