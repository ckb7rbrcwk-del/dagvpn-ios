
import SwiftUI

struct ContentView: View {
    @State private var selectedCountry = "France"
    @State private var isConnected = false

    private let countries = [
        "France",
        "Germany",
        "Netherlands",
        "United States",
        "United Kingdom",
        "Japan",
        "Turkey",
        "Poland"
    ]

    var body: some View {
        ZStack {
            Color(red: 0.04, green: 0.07, blue: 0.09)
                .ignoresSafeArea()

            VStack(spacing: 30) {
                Text("DAGVPN")
                    .font(.system(size: 34, weight: .bold))
                    .foregroundColor(.white)

                Text("YOUR NETWORK. YOUR CONTROL.")
                    .font(.system(size: 10, weight: .medium))
                    .foregroundColor(.gray)

                Spacer()

                Text(isConnected ? "Connected" : "Disconnected")
                    .font(.title2.bold())
                    .foregroundColor(isConnected ? .green : .gray)

                Button {
                    isConnected.toggle()
                } label: {
                    Image(systemName: "power")
                        .font(.system(size: 42, weight: .bold))
                        .foregroundColor(.white)
                        .frame(width: 115, height: 115)
                        .background(
                            isConnected ? Color.red : Color.green
                        )
                        .clipShape(Circle())
                }

                Text("Select your location")
                    .foregroundColor(.white)

                Picker("Country", selection: $selectedCountry) {
                    ForEach(countries, id: \.self) { country in
                        Text(country).tag(country)
                    }
                }
                .pickerStyle(.menu)
                .tint(.green)

                Spacer()

                Text("DAGVPN • Version 1.0")
                    .font(.caption)
                    .foregroundColor(.gray)
            }
            .padding()
        }
    }
}
