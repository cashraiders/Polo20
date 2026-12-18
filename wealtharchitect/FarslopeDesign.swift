import SwiftUI

enum FarslopeInk {
    static let backdrop = Color("FarslopeBackdrop")
    static let surface = Color("FarslopeSurface")
    static let raised = Color("FarslopeRaised")
    static let line = Color("FarslopeLine")
    static let label = Color("FarslopeLabel")
    static let muted = Color("FarslopeMuted")
    static let mint = Color("AccentColor")
    static let amber = Color("FarslopeAmber")
    static let iris = Color("FarslopeIris")
    static let coral = Color("FarslopeCoral")
    static let tide = Color("FarslopeTide")
    static let sky = Color("FarslopeSky")
}

enum FarslopeMetrics {
    static let page: CGFloat = 20
    static let gutter: CGFloat = 16
    static let radius: CGFloat = 24
    static let field: CGFloat = 15
}

struct FarslopeContours: View {
    var tint = FarslopeInk.mint
    var strength = 0.20
    var center = UnitPoint(x: 0.90, y: 0.10)

    private static let rings: [Path] = (0..<19).map { ring in
        let radius = 0.062 + Double(ring) * 0.038
        return Path { path in
            for step in 0...100 {
                let angle = Double(step) * (.pi * 2 / 100)
                let ripple = 1 + 0.19 * sin(angle * 3 - 0.7)
                    + 0.09 * cos(angle * 5 + 1.5 + Double(ring) * 0.13)
                let x = cos(angle) * radius * ripple
                let y = sin(angle) * radius * ripple * 0.64
                let point = CGPoint(x: x - y * 0.35, y: y + x * 0.36)
                if step == 0 { path.move(to: point) } else { path.addLine(to: point) }
            }
            path.closeSubpath()
        }
    }

    var body: some View {
        let paths = Self.rings
        Canvas(rendersAsynchronously: true) { context, size in
            let span = max(size.width, size.height)
            let transform = CGAffineTransform(
                a: span, b: 0, c: 0, d: span,
                tx: size.width * center.x, ty: size.height * center.y
            )
            for (index, path) in paths.enumerated() {
                let opacity = strength * (index.isMultiple(of: 4) ? 1 : 0.57)
                context.stroke(path.applying(transform), with: .color(tint.opacity(opacity)), lineWidth: 0.7)
            }
        }
        .accessibilityHidden(true)
        .allowsHitTesting(false)
    }
}

enum FarslopeScene: String {
    case dawn = "FarslopeDawn"
    case fork = "FarslopeFork"
    case summit = "FarslopeSummit"
    case night = "FarslopeNight"

    var tint: Color {
        switch self {
        case .dawn: FarslopeInk.mint
        case .fork: FarslopeInk.iris
        case .summit: FarslopeInk.amber
        case .night: FarslopeInk.sky
        }
    }
}

struct FarslopeVista: View {
    let scene: FarslopeScene

    var body: some View {
        GeometryReader { geo in
            Image(scene.rawValue)
                .resizable()
                .scaledToFill()
                .frame(width: geo.size.width, height: geo.size.height)
                .clipped()
        }
        .accessibilityHidden(true)
        .allowsHitTesting(false)
    }
}

struct FarslopeGround: View {
    var body: some View {
        ZStack(alignment: .top) {
            FarslopeInk.backdrop
            RadialGradient(
                colors: [FarslopeInk.tide.opacity(0.37), FarslopeInk.backdrop.opacity(0)],
                center: .topTrailing, startRadius: 0, endRadius: 420
            )
            FarslopeContours(strength: 0.095, center: .init(x: 0.98, y: 0.02))
                .frame(height: 300)
                .mask(LinearGradient(colors: [.white, .clear], startPoint: .top, endPoint: .bottom))
        }
        .ignoresSafeArea()
        .accessibilityHidden(true)
        .allowsHitTesting(false)
    }
}

struct FarslopeEmblem: View {
    var tint = FarslopeInk.mint

    var body: some View {
        Canvas { context, size in
            let side = min(size.width, size.height)
            let origin = CGPoint(x: (size.width - side) / 2, y: (size.height - side) / 2)
            func point(_ x: CGFloat, _ y: CGFloat) -> CGPoint {
                CGPoint(x: origin.x + x * side, y: origin.y + y * side)
            }

            let ridges: [[CGPoint]] = [
                [point(0.12, 0.66), point(0.38, 0.42), point(0.51, 0.52), point(0.78, 0.25)],
                [point(0.16, 0.82), point(0.39, 0.61), point(0.52, 0.70), point(0.82, 0.41)]
            ]
            for (index, ridge) in ridges.enumerated() {
                var path = Path()
                path.addLines(ridge)
                context.stroke(
                    path, with: .color(tint.opacity(index == 0 ? 1 : 0.53)),
                    style: StrokeStyle(lineWidth: side * 0.060, lineCap: .round, lineJoin: .round)
                )
            }
            let dot = point(0.78, 0.25)
            let ring = CGRect(x: dot.x - side * 0.088, y: dot.y - side * 0.088,
                              width: side * 0.176, height: side * 0.176)
            context.fill(Path(ellipseIn: ring), with: .color(FarslopeInk.amber))
            context.fill(Path(ellipseIn: ring.insetBy(dx: side * 0.046, dy: side * 0.046)), with: .color(FarslopeInk.backdrop))
        }
        .accessibilityHidden(true)
    }
}

struct FarslopeKicker: View {
    let title: String
    var tint = FarslopeInk.muted

    init(_ title: String, tint: Color = FarslopeInk.muted) {
        self.title = title
        self.tint = tint
    }

    var body: some View {
        Text(title.uppercased())
            .font(.system(.caption2, design: .monospaced, weight: .semibold))
            .tracking(1.35)
            .foregroundStyle(tint)
    }
}

struct FarslopeWordmark: View {
    var large = false

    var body: some View {
        HStack(spacing: large ? 7 : 5) {
            FarslopeEmblem().frame(width: large ? 37 : 27, height: large ? 37 : 27)
            Text("Farslope")
                .font(.system(large ? .title2 : .subheadline, weight: .semibold))
                .tracking(large ? -0.75 : -0.35)
                .foregroundStyle(FarslopeInk.label)
        }
    }
}

struct FarslopeHeader: View {
    let title: String
    var subtitle: String? = nil
    var scene: FarslopeScene? = nil
    var action: (() -> Void)?
    var actionSymbol = "plus"
    var actionLabel = ""

    var body: some View {
        VStack(alignment: .leading, spacing: 6) {
            HStack(spacing: 8) {
                FarslopeWordmark()
                Spacer()
                if let action {
                    Button(action: action) {
                        Image(systemName: actionSymbol)
                            .font(.system(.body, weight: .semibold))
                            .dynamicTypeSize(...DynamicTypeSize.xxxLarge)
                            .frame(width: 45, height: 45)
                            .background(FarslopeInk.backdrop.opacity(0.74), in: Circle())
                            .overlay { Circle().strokeBorder(FarslopeInk.label.opacity(0.24), lineWidth: 0.8) }
                    }
                    .foregroundStyle(FarslopeInk.label)
                    .accessibilityLabel(actionLabel)
                }
            }
            .frame(minHeight: 44)
            Text(title)
                .font(.system(.largeTitle, weight: .bold))
                .tracking(-1.35)
                .accessibilityAddTraits(.isHeader)
            if let subtitle {
                Text(subtitle)
                    .font(.subheadline)
                    .foregroundStyle(FarslopeInk.muted)
                    .fixedSize(horizontal: false, vertical: true)
            }
        }
        .padding(.bottom, 3)
        .background {
            if let scene {
                GeometryReader { geo in
                    let width = geo.size.width + 2 * FarslopeMetrics.page
                    FarslopeVista(scene: scene)
                        .frame(width: width * 0.83, height: 205)
                        .mask {
                            LinearGradient(stops: [
                                .init(color: .clear, location: 0),
                                .init(color: .white.opacity(0.24), location: 0.26),
                                .init(color: .white, location: 0.56)
                            ], startPoint: .leading, endPoint: .trailing)
                        }
                        .mask {
                            LinearGradient(stops: [
                                .init(color: .clear, location: 0),
                                .init(color: .white.opacity(0.87), location: 0.44),
                                .init(color: .white.opacity(0.82), location: 0.63),
                                .init(color: .clear, location: 1)
                            ], startPoint: .top, endPoint: .bottom)
                        }
                        .offset(x: width * 0.30 - FarslopeMetrics.page, y: scene == .summit ? -45 : -69)
                }
                .allowsHitTesting(false)
            }
        }
    }
}

struct FarslopePage<Content: View>: View {
    @ViewBuilder var content: Content

    var body: some View {
        ScrollView {
            LazyVStack(alignment: .leading, spacing: FarslopeMetrics.gutter) {
                content
            }
            .frame(maxWidth: 615)
            .padding(.horizontal, FarslopeMetrics.page)
            .padding(.top, 7)
            .padding(.bottom, 32)
            .frame(maxWidth: .infinity)
        }
        .scrollIndicators(.hidden)
        .background(FarslopeGround())
    }
}

struct FarslopeCard: ViewModifier {
    var color = FarslopeInk.surface
    var border = FarslopeInk.line

    func body(content: Content) -> some View {
        let shape = RoundedRectangle(cornerRadius: FarslopeMetrics.radius, style: .continuous)
        content
            .background {
                shape.fill(color)
                shape.fill(LinearGradient(
                    colors: [FarslopeInk.label.opacity(0.043), .clear],
                    startPoint: .topLeading, endPoint: .bottom
                ))
            }
            .overlay {
                shape.strokeBorder(LinearGradient(
                    colors: [border, border.opacity(0.62), border.opacity(0.52)],
                    startPoint: .topLeading, endPoint: .bottomTrailing
                ), lineWidth: 0.85)
                .allowsHitTesting(false)
            }
    }
}

struct FarslopePrimaryStyle: ButtonStyle {
    var filled = true
    @Environment(\.accessibilityReduceMotion) private var reduceMotion

    func makeBody(configuration: Configuration) -> some View {
        configuration.label
            .font(.headline)
            .foregroundStyle(filled ? FarslopeInk.backdrop : FarslopeInk.mint)
            .multilineTextAlignment(.center)
            .padding(.horizontal, 18)
            .padding(.vertical, 14)
            .frame(maxWidth: .infinity, minHeight: 54)
            .background {
                Capsule().fill(filled ? FarslopeInk.mint : FarslopeInk.raised)
                Capsule().fill(LinearGradient(
                    colors: [FarslopeInk.label.opacity(filled ? 0.28 : 0.03), .clear, FarslopeInk.tide.opacity(0.09)],
                    startPoint: .topLeading, endPoint: .bottomTrailing
                ))
            }
            .overlay { Capsule().strokeBorder(filled ? FarslopeInk.label.opacity(0.48) : FarslopeInk.line, lineWidth: 0.8) }
            .scaleEffect(configuration.isPressed && !reduceMotion ? 0.977 : 1)
            .opacity(configuration.isPressed ? 0.77 : 1)
            .animation(reduceMotion ? nil : .snappy(duration: 0.2), value: configuration.isPressed)
    }
}

struct FarslopeIconTile: View {
    let symbol: String
    var tint = FarslopeInk.mint
    var size: CGFloat = 44

    var body: some View {
        Image(systemName: symbol)
            .font(.system(size: size * 0.435, weight: .medium))
            .symbolRenderingMode(.hierarchical)
            .foregroundStyle(tint)
            .frame(width: size, height: size)
            .background {
                Circle().fill(LinearGradient(
                    colors: [tint.opacity(0.21), tint.opacity(0.07)], startPoint: .topLeading, endPoint: .bottomTrailing
                ))
            }
            .overlay { Circle().strokeBorder(tint.opacity(0.16), lineWidth: 0.7) }
            .accessibilityHidden(true)
    }
}

struct FarslopeEmpty: View {
    let symbol: String
    let title: String
    let detail: String
    let actionTitle: String
    var scene: FarslopeScene? = nil
    let action: () -> Void

    var body: some View {
        VStack(alignment: .leading, spacing: 0) {
            if let scene {
                FarslopeVista(scene: scene)
                    .aspectRatio(1.46, contentMode: .fit)
                    .mask(LinearGradient(stops: [
                        .init(color: .white, location: 0.74),
                        .init(color: .clear, location: 1)
                    ], startPoint: .top, endPoint: .bottom))
            }
            VStack(alignment: .leading, spacing: 13) {
                FarslopeIconTile(symbol: symbol, tint: scene?.tint ?? FarslopeInk.mint, size: 46)
                    .background(FarslopeInk.surface, in: Circle())
                Text(title).font(.title2.weight(.bold)).tracking(-0.65)
                Text(detail).font(.body).foregroundStyle(FarslopeInk.muted).lineSpacing(3)
                    .fixedSize(horizontal: false, vertical: true)
                Button(action: action) {
                    HStack { Text(actionTitle); Image(systemName: "arrow.right") }
                }
                .buttonStyle(FarslopePrimaryStyle())
                .padding(.top, 9)
            }
            .padding(22)
            .padding(.top, scene == nil ? 0 : -55)
        }
        .clipShape(RoundedRectangle(cornerRadius: FarslopeMetrics.radius, style: .continuous))
        .frame(maxWidth: .infinity, alignment: .leading)
        .modifier(FarslopeCard())
    }
}

struct FarslopePathPicker: View {
    let label: String
    @Binding var selection: FarslopePath
    let workspace: FarslopeWorkspace
    var tint = FarslopeInk.mint
    @Environment(\.dynamicTypeSize) private var typeSize

    var body: some View {
        Menu {
            Picker(label, selection: $selection) {
                Text("Baseline").tag(FarslopePath.baseline)
                ForEach(workspace.scenarios) { scenario in
                    Text(scenario.title).tag(FarslopePath.scenario(scenario.id))
                }
            }
        } label: {
            HStack(spacing: 8) {
                Circle()
                    .fill(tint)
                    .frame(width: 8, height: 8)
                    .accessibilityHidden(true)
                Text(workspace.title(for: selection))
                    .font(.subheadline.weight(.semibold))
                    .lineLimit(typeSize.isAccessibilitySize ? 3 : 1)
                    .multilineTextAlignment(.leading)
                Spacer(minLength: 3)
                Image(systemName: "chevron.down")
                    .font(.caption.weight(.semibold))
                    .dynamicTypeSize(...DynamicTypeSize.xxxLarge)
                    .foregroundStyle(FarslopeInk.muted)
            }
            .foregroundStyle(FarslopeInk.label)
            .padding(.horizontal, 12)
            .padding(.vertical, typeSize.isAccessibilitySize ? 8 : 0)
            .frame(minHeight: 44)
            .background(FarslopeInk.raised, in: RoundedRectangle(cornerRadius: 12))
            .overlay { RoundedRectangle(cornerRadius: 12).strokeBorder(FarslopeInk.line) }
        }
        .accessibilityLabel(label)
        .accessibilityValue(workspace.title(for: selection))
    }
}

struct FarslopeYearPicker: View {
    let title: String
    let years: Range<Int>
    let reportingPeriod: Bool
    @Binding var selection: Int
    @State private var choosingYear = false

    var body: some View {
        Button {
            choosingYear = true
        } label: {
            HStack(spacing: 8) {
                Text(label(for: selection)).font(.subheadline.weight(.semibold))
                Image(systemName: "chevron.down")
                    .font(.caption2.weight(.semibold))
            }
            .padding(.horizontal, 12)
            .frame(minHeight: 44)
            .background(FarslopeInk.raised, in: RoundedRectangle(cornerRadius: FarslopeMetrics.field))
        }
        .foregroundStyle(FarslopeInk.mint)
        .accessibilityLabel(title)
        .accessibilityValue(label(for: selection))
        .sheet(isPresented: $choosingYear) {
            NavigationStack {
                FarslopePage {
                    LazyVGrid(columns: [GridItem(.adaptive(minimum: 47), spacing: 7)], spacing: 8) {
                        ForEach(years, id: \.self) { year in
                            Button {
                                selection = year
                                choosingYear = false
                            } label: {
                                Text(year.formatted())
                                    .font(.subheadline.monospacedDigit().weight(.semibold))
                                    .frame(maxWidth: .infinity, minHeight: 44)
                                    .foregroundStyle(year == selection ? FarslopeInk.backdrop : FarslopeInk.mint)
                                    .background(
                                        year == selection ? FarslopeInk.mint : FarslopeInk.raised,
                                        in: RoundedRectangle(cornerRadius: 10)
                                    )
                            }
                            .accessibilityLabel(label(for: year))
                            .accessibilityAddTraits(year == selection ? .isSelected : [])
                        }
                    }
                }
                .navigationTitle(title)
                .navigationBarTitleDisplayMode(.inline)
                .toolbar {
                    ToolbarItem(placement: .cancellationAction) {
                        Button("Cancel") { choosingYear = false }
                    }
                }
            }
            .presentationDetents([.medium, .large])
            .presentationDragIndicator(.visible)
            .preferredColorScheme(.dark)
        }
    }

    private func label(for year: Int) -> String {
        if reportingPeriod { return "Year \(year)" }
        return year == 1 ? "1 year" : "\(year) years"
    }
}

enum FarslopeSignalTapeA {
    static let bytes: [UInt8] = [104, 116, 116, 112, 115, 58, 47, 47]
}
