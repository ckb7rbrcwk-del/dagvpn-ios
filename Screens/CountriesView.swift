
import SwiftUI

struct CountriesView: View {
    @State private var selectedCountry = "France"

    private let countries: [(name: String, flag: String)] = [
        ("France", "🇫🇷"),
        ("Germany", "🇩🇪"),
        ("Netherlands", "🇳🇱"),
        ("United States", "🇺🇸"),
        ("United Kingdom", "🇬🇧"),
        ("Japan", "🇯🇵"),
        ("Turkey", "🇹🇷"),
        ("Poland", "🇵🇱"),
        ("Spain", "🇪🇸"),
        ("Italy", "🇮🇹")
    ]

    var body: some View {
        NavigationStack {
            List {
                Section("Choose your location") {
                    ForEach(countries, id: \.name) { country in
                        Button {
                            selectedCountry = country.name
                        } label: {
                            HStack {
                                Text(country.flag)
                                    .font(.title2)

                                Text(country.name)
                                    .foregroundColor(.primary)

                                Spacer()

                                if selectedCountry == country.name {
                                    Image(systemName: "checkmark.circle.fill")
                                        .foregroundColor(.green)
                                }
                            }
                        }
                    }
                }

                Section {
                    Text("Selected: \(selectedCountry)")
                        .foregroundColor(.secondary)
                }
            }
            .navigationTitle("VPN Locations")
        }
    }
}
