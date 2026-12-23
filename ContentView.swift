import SwiftUI

@main
struct SwanESPApp: App {
    var body: some Scene {
        WindowGroup {
            ContentView()
                .preferredColorScheme(.dark)
        }
    }
}

struct ContentView: View {
    @State private var boxESP = true
    @State private var nameESP = true
    @State private var distanceESP = false
    @State private var healthESP = true
    @State private var menuVisible = true
    @State private var accent = Color.cyan
    @State private var opacity = 0.92

    var body: some View {
        ZStack {
            LinearGradient(
                colors: [Color(red: 0.035, green: 0.045, blue: 0.075),
                         Color(red: 0.075, green: 0.09, blue: 0.14)],
                startPoint: .topLeading,
                endPoint: .bottomTrailing
            )
            .ignoresSafeArea()

            ScrollView {
                VStack(spacing: 18) {
                    header

                    if menuVisible {
                        VStack(spacing: 14) {
                            sectionTitle("VISUALS", icon: "eye")
                            ToggleRow(title: "Box ESP", subtitle: "Player bounding boxes", icon: "viewfinder", isOn: $boxESP, tint: accent)
                            ToggleRow(title: "Name ESP", subtitle: "Player name labels", icon: "person.text.rectangle", isOn: $nameESP, tint: accent)
                            ToggleRow(title: "Distance", subtitle: "Distance indicator", icon: "ruler", isOn: $distanceESP, tint: accent)
                            ToggleRow(title: "Health", subtitle: "Health bar preview", icon: "heart", isOn: $healthESP, tint: accent)

                            Divider().overlay(Color.white.opacity(0.08))

                            sectionTitle("APPEARANCE", icon: "paintpalette")
                            HStack {
                                Label("Accent color", systemImage: "circle.lefthalf.filled")
                                    .font(.system(size: 14, weight: .medium))
                                Spacer()
                                colorDot(.cyan)
                                colorDot(.purple)
                                colorDot(.green)
                                colorDot(.orange)
                            }

                            VStack(alignment: .leading, spacing: 8) {
                                HStack {
                                    Text("Panel opacity")
                                    Spacer()
                                    Text("\(Int(opacity * 100))%")
                                        .foregroundStyle(.white.opacity(0.55))
                                        .monospacedDigit()
                                }
                                .font(.system(size: 13, weight: .medium))
                                Slider(value: $opacity, in: 0.55...1.0)
                                    .tint(accent)
                            }
                        }
                        .padding(18)
                        .background(Color(red: 0.075, green: 0.09, blue: 0.14).opacity(opacity))
                        .clipShape(RoundedRectangle(cornerRadius: 22))
                        .overlay(RoundedRectangle(cornerRadius: 22).stroke(.white.opacity(0.09), lineWidth: 1))
                        .transition(.opacity.combined(with: .move(edge: .top)))
                    }

                    previewCard

                    Button {
                        withAnimation(.spring(response: 0.35, dampingFraction: 0.82)) {
                            menuVisible.toggle()
                        }
                    } label: {
                        Label(menuVisible ? "HIDE MENU" : "SHOW MENU",
                              systemImage: menuVisible ? "chevron.up" : "chevron.down")
                            .font(.system(size: 12, weight: .bold, design: .rounded))
                            .tracking(1.2)
                            .frame(maxWidth: .infinity)
                            .padding(.vertical, 14)
                            .background(accent.opacity(0.16))
                            .foregroundStyle(accent)
                            .clipShape(RoundedRectangle(cornerRadius: 14))
                    }

                    Text("STANDALONE UI DEMO • NO GAME DATA")
                        .font(.system(size: 9, weight: .semibold, design: .monospaced))
                        .tracking(1.4)
                        .foregroundStyle(.white.opacity(0.3))
                }
                .padding(20)
                .frame(maxWidth: 520)
            }
        }
    }

    private var header: some View {
        HStack(spacing: 12) {
            ZStack {
                RoundedRectangle(cornerRadius: 13)
                    .fill(accent.opacity(0.18))
                    .frame(width: 46, height: 46)
                Image(systemName: "scope")
                    .font(.system(size: 22, weight: .bold))
                    .foregroundStyle(accent)
            }
            VStack(alignment: .leading, spacing: 3) {
                Text("SWAN ESP")
                    .font(.system(size: 20, weight: .black, design: .rounded))
                    .tracking(1.5)
                Text("STANDOFF 2  /  IOS PANEL")
                    .font(.system(size: 9, weight: .bold, design: .monospaced))
                    .tracking(1.2)
                    .foregroundStyle(.white.opacity(0.42))
            }
            Spacer()
            Circle().fill(Color.green).frame(width: 7, height: 7)
            Text("READY")
                .font(.system(size: 10, weight: .bold, design: .monospaced))
                .foregroundStyle(.green)
        }
        .padding(.bottom, 2)
    }

    private var previewCard: some View {
        VStack(alignment: .leading, spacing: 12) {
            HStack {
                Text("PREVIEW")
                    .font(.system(size: 10, weight: .bold, design: .monospaced))
                    .tracking(1.4)
                    .foregroundStyle(.white.opacity(0.45))
                Spacer()
                Text("DEMO")
                    .font(.system(size: 9, weight: .bold, design: .monospaced))
                    .padding(.horizontal, 8)
                    .padding(.vertical, 4)
                    .background(accent.opacity(0.15))
                    .foregroundStyle(accent)
                    .clipShape(Capsule())
            }

            ZStack {
                RoundedRectangle(cornerRadius: 14)
                    .fill(Color(red: 0.035, green: 0.045, blue: 0.065))
                // Decorative target illustration; not connected to a game.
                VStack(spacing: 4) {
                    Text("PLAYER")
                        .font(.system(size: 9, weight: .bold, design: .monospaced))
                        .foregroundStyle(accent)
                    RoundedRectangle(cornerRadius: 5)
                        .stroke(accent, lineWidth: 1.5)
                        .frame(width: 62, height: 76)
                        .overlay {
                            VStack {
                                HStack(spacing: 3) {
                                    Capsule().fill(.green).frame(height: 3)
                                    Capsule().fill(.green.opacity(0.25)).frame(height: 3)
                                }
                                Spacer()
                                Text("DEMO ONLY")
                                    .font(.system(size: 7, weight: .bold, design: .monospaced))
                                    .foregroundStyle(.white.opacity(0.45))
                            }
                            .padding(5)
                        }
                }
            }
            .frame(height: 132)
        }
        .padding(16)
        .background(Color.white.opacity(0.035))
        .clipShape(RoundedRectangle(cornerRadius: 18))
        .overlay(RoundedRectangle(cornerRadius: 18).stroke(.white.opacity(0.07), lineWidth: 1))
    }

    private func sectionTitle(_ title: String, icon: String) -> some View {
        HStack(spacing: 8) {
            Image(systemName: icon).foregroundStyle(accent)
            Text(title)
                .font(.system(size: 10, weight: .heavy, design: .monospaced))
                .tracking(1.5)
                .foregroundStyle(.white.opacity(0.55))
            Spacer()
        }
    }

    private func colorDot(_ color: Color) -> some View {
        Button { accent = color } label: {
            Circle()
                .fill(color)
                .frame(width: 20, height: 20)
                .padding(3)
                .overlay(Circle().stroke(accent == color ? .white : .clear, lineWidth: 1))
        }
        .buttonStyle(.plain)
    }
}

struct ToggleRow: View {
    let title: String
    let subtitle: String
    let icon: String
    @Binding var isOn: Bool
    let tint: Color

    var body: some View {
        HStack(spacing: 12) {
            Image(systemName: icon)
                .font(.system(size: 15, weight: .semibold))
                .foregroundStyle(isOn ? tint : .white.opacity(0.38))
                .frame(width: 34, height: 34)
                .background((isOn ? tint : Color.white).opacity(0.09))
                .clipShape(RoundedRectangle(cornerRadius: 10))
            VStack(alignment: .leading, spacing: 3) {
                Text(title).font(.system(size: 14, weight: .semibold))
                Text(subtitle).font(.system(size: 10))
                    .foregroundStyle(.white.opacity(0.42))
            }
            Spacer()
            Toggle(title, isOn: $isOn)
                .labelsHidden()
                .tint(tint)
                .scaleEffect(0.85, anchor: .trailing)
        }
        .padding(.vertical, 2)
    }
}
