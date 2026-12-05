import SwiftUI

struct ContentView: View {
    @State private var version: String = LightCraftBridge.engineVersion()

    var body: some View {
        NavigationStack {
            VStack(spacing: 20) {
                Image(systemName: "camera.aperture")
                    .font(.system(size: 64))
                    .foregroundStyle(.tint)

                Text("LightCraft for iPadOS")
                    .font(.largeTitle.bold())

                Text("Rust Engine Version: \(version)")
                    .font(.headline)
                    .foregroundStyle(.secondary)
                    .padding(.horizontal, 16)
                    .padding(.vertical, 8)
                    .background(.ultraThinMaterial, in: Capsule())
            }
            .padding()
            .navigationTitle("LightCraft")
        }
    }
}
