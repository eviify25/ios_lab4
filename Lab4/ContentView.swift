import Foundation
import SwiftUI

struct ContentView: View {
    @State private var displayName = "eviify25"

    private var profileName: String {
        let name = displayName.trimmingCharacters(in: .whitespacesAndNewlines)
        return name.isEmpty ? "eviify25" : name
    }

    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 24) {
                Text("Про мене")
                    .font(.largeTitle.bold())
                    .accessibilityAddTraits(.isHeader)

                profileHeader

                VStack(alignment: .leading, spacing: 12) {
                    Text("Виконую лабораторні роботи з курсу «Програмування мобільних систем».")
                        .font(.body)
                        .foregroundStyle(.secondary)

                    Text("Ім’я або псевдонім")
                        .font(.subheadline.weight(.semibold))

                    TextField("Введіть ім’я", text: $displayName)
                        .font(.body)
                        .textInputAutocapitalization(.never)
                        .autocorrectionDisabled()
                        .submitLabel(.done)
                        .padding(12)
                        .background(.background, in: RoundedRectangle(cornerRadius: 12))
                        .accessibilityLabel("Ім’я або псевдонім")
                        .accessibilityIdentifier("profile.name")
                }

                projectsSection
            }
            .padding(.horizontal, 20)
            .padding(.vertical, 24)
            .frame(maxWidth: 560)
            .frame(maxWidth: .infinity)
        }
        .scrollDismissesKeyboard(.interactively)
        .background {
            Color(uiColor: .systemGroupedBackground).ignoresSafeArea()
        }
    }

    private var profileHeader: some View {
        VStack(alignment: .leading, spacing: 4) {
            Text(profileName)
                .font(.title2.bold())
                .lineLimit(2)
                .accessibilityIdentifier("profile.displayName")

            Text("Розробка для iOS")
                .font(.subheadline)
                .foregroundStyle(.white.opacity(0.9))
        }
        .foregroundStyle(.white)
        .padding(20)
        .frame(maxWidth: .infinity, minHeight: 184, alignment: .bottomLeading)
        .background {
            ZStack {
                GeometryReader { geometry in
                    Image(decorative: "HeroCamera")
                        .resizable()
                        .scaledToFill()
                        .frame(width: geometry.size.width, height: geometry.size.height)
                        .clipped()
                }

                LinearGradient(
                    colors: [.clear, .black.opacity(0.82)],
                    startPoint: .center,
                    endPoint: .bottom
                )
            }
        }
        .clipShape(RoundedRectangle(cornerRadius: 20))
    }

    private var projectsSection: some View {
        VStack(alignment: .leading, spacing: 10) {
            Text("Навчальні проєкти")
                .font(.title3.bold())
                .accessibilityAddTraits(.isHeader)

            VStack(spacing: 0) {
                projectRow("Моделі фотокамер", detail: "Swift Playground", icon: "camera")
                Divider().padding(.leading, 60)
                projectRow("Анкета фотографа", detail: "Storyboard та UIKit", icon: "person.crop.rectangle")
            }
            .background(.background, in: RoundedRectangle(cornerRadius: 16))
        }
    }

    private func projectRow(_ title: String, detail: String, icon: String) -> some View {
        HStack(spacing: 12) {
            Image(systemName: icon)
                .font(.body.weight(.semibold))
                .foregroundStyle(Color.indigo)
                .frame(width: 36, height: 36)
                .background(Color.indigo.opacity(0.12), in: RoundedRectangle(cornerRadius: 10))
                .accessibilityHidden(true)

            VStack(alignment: .leading, spacing: 3) {
                Text(title)
                    .font(.subheadline.weight(.semibold))
                Text(detail)
                    .font(.footnote)
                    .foregroundStyle(.secondary)
            }
        }
        .frame(maxWidth: .infinity, alignment: .leading)
        .padding(12)
        .accessibilityElement(children: .combine)
    }
}

#Preview {
    ContentView()
}
