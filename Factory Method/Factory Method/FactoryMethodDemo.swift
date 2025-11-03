import SwiftUI

public struct FactoryMethodDemo: View {
    public init() {}
    public var body: some View {
        NavigationStack {
            VStack(spacing: 12) {
                Text("Factory Method Demo")
                    .font(.largeTitle)
                    .bold()
                Text("Replace this placeholder with your actual demo content.")
                    .foregroundStyle(.secondary)
            }
            .padding()
            .navigationTitle("Factory Method")
        }
    }
}

#Preview {
    FactoryMethodDemo()
}
