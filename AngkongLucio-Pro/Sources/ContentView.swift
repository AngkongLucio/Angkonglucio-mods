import SwiftUI

private enum ALSection: String, CaseIterable, Identifiable {
    case overview = "Overview"
    case apps = "Apps & Processes"
    case memory = "Memory Lab"
    case patches = "Static Patches"
    case pointers = "Pointer Tools"
    case scripts = "Script Workspace"
    case dylib = "Dylib Workshop"
    case arm = "ARM64 Studio"
    case menu = "Mod Menu Factory"
    case ai = "AI Assistant"
    case mcp = "MCP Bridge"
    case settings = "Settings"

    var id: String { rawValue }

    var symbol: String {
        switch self {
        case .overview: "square.grid.2x2.fill"
        case .apps: "app.badge"
        case .memory: "memorychip"
        case .patches: "wrench.and.screwdriver"
        case .pointers: "point.3.connected.trianglepath.dotted"
        case .scripts: "curlybraces"
        case .dylib: "shippingbox"
        case .arm: "cpu"
        case .menu: "slider.horizontal.3"
        case .ai: "sparkles"
        case .mcp: "network"
        case .settings: "gearshape"
        }
    }

    var detail: String {
        switch self {
        case .overview: "Your independent modding and development workspace."
        case .apps: "Browse and attach only to apps you own or are authorized to test."
        case .memory: "Search and inspect memory in an authorized target process."
        case .patches: "Create, organize, import, and export patch definitions."
        case .pointers: "Build and verify pointer chains and byte signatures."
        case .scripts: "Manage local scripts and reusable development snippets."
        case .dylib: "Prepare your own libraries and packaging configuration."
        case .arm: "ARM64 assembly and disassembly workspace."
        case .menu: "Design and preview your own configurable mod menus."
        case .ai: "Connect your own AI provider and API key."
        case .mcp: "Expose selected tools through an authenticated local bridge."
        case .settings: "Branding, providers, privacy, and app preferences."
        }
    }
}

struct ContentView: View {
    @State private var selection: ALSection? = .overview

    var body: some View {
        NavigationSplitView {
            List(ALSection.allCases, selection: $selection) { section in
                Label(section.rawValue, systemImage: section.symbol)
                    .tag(section as ALSection?)
            }
            .navigationTitle("AngkongLucio-Pro")
            .listStyle(.sidebar)
        } detail: {
            if let selection {
                SectionHome(section: selection)
            } else {
                SectionHome(section: .overview)
            }
        }
        .tint(Color(red: 0.92, green: 0.16, blue: 0.22))
    }
}

private struct SectionHome: View {
    let section: ALSection

    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 22) {
                HStack(spacing: 14) {
                    Image(systemName: section.symbol)
                        .font(.system(size: 28, weight: .semibold))
                        .foregroundStyle(Color(red: 1, green: 0.24, blue: 0.28))
                        .frame(width: 58, height: 58)
                        .background(.white.opacity(0.07), in: RoundedRectangle(cornerRadius: 16))
                    VStack(alignment: .leading, spacing: 4) {
                        Text(section.rawValue)
                            .font(.largeTitle.bold())
                        Text("ANGKONGLUCIO • PRO")
                            .font(.caption.weight(.bold))
                            .tracking(1.8)
                            .foregroundStyle(.secondary)
                    }
                }

                Text(section.detail)
                    .font(.title3)
                    .foregroundStyle(.secondary)

                if section == .overview {
                    LazyVGrid(columns: [GridItem(.adaptive(minimum: 220), spacing: 14)], spacing: 14) {
                        ForEach(ALSection.allCases.filter { $0 != .overview }) { item in
                            NavigationLink(value: item) {
                                FeatureCard(section: item)
                            }
                            .buttonStyle(.plain)
                        }
                    }
                } else {
                    VStack(alignment: .leading, spacing: 12) {
                        Label("Independent module", systemImage: "checkmark.shield")
                            .font(.headline)
                        Text("This workspace is scaffolded. Its engine and controls will be implemented and tested as separate modules.")
                            .foregroundStyle(.secondary)
                        Text("No Vanson account, license endpoint, or credit service is configured in this project.")
                            .foregroundStyle(.secondary)
                    }
                    .padding(18)
                    .frame(maxWidth: .infinity, alignment: .leading)
                    .background(.white.opacity(0.055), in: RoundedRectangle(cornerRadius: 18))
                }
            }
            .padding(24)
            .frame(maxWidth: 1000, alignment: .leading)
        }
        .background(Color(red: 0.035, green: 0.04, blue: 0.055))
        .navigationTitle(section.rawValue)
        .navigationDestination(for: ALSection.self) { destination in
            SectionHome(section: destination)
        }
    }
}

private struct FeatureCard: View {
    let section: ALSection

    var body: some View {
        HStack(spacing: 12) {
            Image(systemName: section.symbol)
                .font(.title2)
                .foregroundStyle(Color(red: 1, green: 0.25, blue: 0.3))
                .frame(width: 42, height: 42)
                .background(.white.opacity(0.07), in: RoundedRectangle(cornerRadius: 12))
            VStack(alignment: .leading, spacing: 4) {
                Text(section.rawValue).font(.headline)
                Text(section.detail)
                    .font(.caption)
                    .foregroundStyle(.secondary)
                    .lineLimit(2)
            }
            Spacer(minLength: 0)
            Image(systemName: "chevron.right")
                .font(.caption.bold())
                .foregroundStyle(.tertiary)
        }
        .padding(14)
        .frame(maxWidth: .infinity, alignment: .leading)
        .background(.white.opacity(0.055), in: RoundedRectangle(cornerRadius: 16))
    }
}
