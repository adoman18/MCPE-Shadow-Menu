import SwiftUI

struct Feature: Identifiable {
    let id = UUID()
    let name: String
    let subtitle: String
    var enabled = false
}

struct ContentView: View {
    @State private var menuExpanded = true
    @State private var features = [
        Feature(name: "Player ESP", subtitle: "Visual demo only"),
        Feature(name: "Animal ESP", subtitle: "Visual demo only"),
        Feature(name: "KillAura Simulator", subtitle: "Targeting animation demo"),
        Feature(name: "Speed Lab", subtitle: "Speed setting preview"),
        Feature(name: "Fly Lab", subtitle: "Flight control preview")
    ]

    var body: some View {
        ZStack {
            LinearGradient(colors: [Color(red: 0.025, green: 0.04, blue: 0.09),
                                    Color(red: 0.02, green: 0.10, blue: 0.18)],
                           startPoint: .topLeading, endPoint: .bottomTrailing)
                .ignoresSafeArea()

            VStack(spacing: 22) {
                HStack {
                    VStack(alignment: .leading, spacing: 5) {
                        Text("MCPE").font(.system(size: 15, weight: .black, design: .rounded))
                            .tracking(4).foregroundStyle(.cyan)
                        Text("SHADOW MENU").font(.system(size: 29, weight: .black, design: .rounded))
                            .foregroundStyle(.white)
                    }
                    Spacer()
                    Image(systemName: "hexagon.fill")
                        .font(.system(size: 34)).foregroundStyle(.cyan)
                        .shadow(color: .cyan.opacity(0.7), radius: 14)
                }

                HStack {
                    Label("CONTROL CENTER", systemImage: "slider.horizontal.3")
                    Spacer()
                    Text("DEMO").font(.caption2.bold()).padding(.horizontal, 10)
                        .padding(.vertical, 5).background(.cyan.opacity(0.18))
                        .clipShape(Capsule()).foregroundStyle(.cyan)
                }
                .font(.caption.bold()).foregroundStyle(.white.opacity(0.65))

                VStack(spacing: 0) {
                    Button {
                        withAnimation(.spring(response: 0.35)) { menuExpanded.toggle() }
                    } label: {
                        HStack {
                            Text("FEATURES").font(.headline.weight(.bold))
                            Spacer()
                            Image(systemName: menuExpanded ? "chevron.up" : "chevron.down")
                        }
                        .foregroundStyle(.white).padding(16)
                    }
                    if menuExpanded {
                        ForEach($features) { $feature in
                            Toggle(isOn: $feature.enabled) {
                                VStack(alignment: .leading, spacing: 4) {
                                    Text(feature.name).font(.system(.body, design: .rounded).bold())
                                        .foregroundStyle(.white)
                                    Text(feature.subtitle).font(.caption).foregroundStyle(.white.opacity(0.48))
                                }
                            }
                            .tint(.cyan)
                            .padding(.horizontal, 16).padding(.vertical, 12)
                            Divider().overlay(.white.opacity(0.08)).padding(.leading, 16)
                        }
                    }
                }
                .background(Color(red: 0.055, green: 0.09, blue: 0.15).opacity(0.96))
                .clipShape(RoundedRectangle(cornerRadius: 22))
                .overlay(RoundedRectangle(cornerRadius: 22).stroke(.cyan.opacity(0.35), lineWidth: 1))
                .shadow(color: .cyan.opacity(0.10), radius: 22)

                VStack(alignment: .leading, spacing: 8) {
                    Label("Standalone companion app", systemImage: "info.circle")
                        .font(.subheadline.bold()).foregroundStyle(.cyan)
                    Text("These switches are interface demonstrations. This app does not connect to Minecraft, read game memory, draw over the game, or affect other players.")
                        .font(.footnote).foregroundStyle(.white.opacity(0.62))
                        .fixedSize(horizontal: false, vertical: true)
                }
                .padding(16)
                .frame(maxWidth: .infinity, alignment: .leading)
                .background(.white.opacity(0.045))
                .clipShape(RoundedRectangle(cornerRadius: 16))

                Spacer(minLength: 0)
                Text("SHADOW MENU  •  iOS")
                    .font(.caption2.weight(.bold)).tracking(2)
                    .foregroundStyle(.white.opacity(0.28))
            }
            .padding(22)
        }
    }
}

#Preview {
    ContentView()
}
