import SwiftUI

struct ContentView: View {
    @AppStorage("clickInterval") private var clickInterval = 0.5
    @AppStorage("repeatForever") private var repeatForever = true
    @State private var showGuide = false
    private var clicksPerSecond: Double { 1 / max(clickInterval, 0.05) }

    var body: some View {
        NavigationStack {
            ZStack {
                Color(red: 0.025, green: 0.04, blue: 0.075).ignoresSafeArea()
                ScrollView {
                    VStack(spacing: 20) {
                        VStack(spacing: 8) {
                            Image(systemName: "hand.tap.fill").font(.system(size: 44, weight: .semibold)).foregroundStyle(.cyan).padding(.top, 12)
                            Text("DIAMOND").font(.system(size: 30, weight: .black, design: .rounded)).tracking(3)
                            Text("AUTOCLICKER").font(.system(size: 14, weight: .bold, design: .rounded)).tracking(5).foregroundStyle(.cyan)
                            Text("Настрой свой темп нажатий").font(.subheadline).foregroundStyle(.white.opacity(0.6))
                        }
                        VStack(alignment: .leading, spacing: 16) {
                            Label("СКОРОСТЬ КЛИКОВ", systemImage: "speedometer").font(.headline).foregroundStyle(.cyan)
                            HStack(alignment: .firstTextBaseline) {
                                Text(String(format: "%.0f", clickInterval * 1000)).font(.system(size: 38, weight: .bold, design: .rounded)).monospacedDigit()
                                Text("мс между нажатиями").font(.caption).foregroundStyle(.white.opacity(0.55))
                            }
                            Slider(value: $clickInterval, in: 0.1...5.0, step: 0.1).tint(.cyan)
                            HStack {
                                Text("100 мс · быстрее")
                                Spacer()
                                Text("5000 мс · медленнее")
                            }.font(.caption2).foregroundStyle(.white.opacity(0.45))
                            HStack {
                                Text("Расчётная частота").foregroundStyle(.white.opacity(0.6))
                                Spacer()
                                Text(String(format: "%.1f клика/сек", clicksPerSecond)).fontWeight(.semibold).foregroundStyle(.cyan)
                            }
                        }.padding(18).background(Color.white.opacity(0.06), in: RoundedRectangle(cornerRadius: 22))
                        VStack(alignment: .leading, spacing: 14) {
                            Label("РЕЖИМ РАБОТЫ", systemImage: "repeat").font(.headline).foregroundStyle(.cyan)
                            Toggle("Повторять без остановки", isOn: $repeatForever).tint(.cyan)
                            Text("Режим сохраняется в приложении. Самостоятельно нажимать в других приложениях iOS не разрешает.").font(.caption).foregroundStyle(.white.opacity(0.55))
                        }.padding(18).background(Color.white.opacity(0.06), in: RoundedRectangle(cornerRadius: 22))
                        Button { showGuide = true } label: {
                            Label("Инструкция настройки iOS", systemImage: "slider.horizontal.3")
                                .font(.headline).foregroundStyle(.black).frame(maxWidth: .infinity).padding(.vertical, 17)
                                .background(LinearGradient(colors: [.cyan, Color(red: 0.2, green: 0.65, blue: 1)], startPoint: .leading, endPoint: .trailing), in: RoundedRectangle(cornerRadius: 16))
                        }
                        Text("DIAMOND AUTOCLICKER — приложение-компаньон. «Управление переключателями» не гарантирует произвольные повторные касания в любой игре.")
                            .font(.footnote).foregroundStyle(.white.opacity(0.48)).multilineTextAlignment(.center)
                    }.padding(20)
                }
            }
            .toolbar(.hidden, for: .navigationBar)
            .sheet(isPresented: $showGuide) { SetupGuideView().presentationDetents([.medium, .large]).presentationDragIndicator(.visible) }
        }.tint(.cyan)
    }
}

struct SetupGuideView: View {
    @Environment(\.dismiss) private var dismiss
    var body: some View {
        NavigationStack {
            List {
                Section("Настройка iPhone") {
                    Label("Открой Настройки → Универсальный доступ.", systemImage: "1.circle.fill")
                    Label("Выбери «Управление переключателями».", systemImage: "2.circle.fill")
                    Label("Открой «Рецепты» и создай рецепт для нужного действия.", systemImage: "3.circle.fill")
                    Label("Добавь переключатель и настрой жест, если он подходит.", systemImage: "4.circle.fill")
                    Label("Назначь рецепт и сначала проверь его в безопасном приложении.", systemImage: "5.circle.fill")
                }
                Section {
                    Text("Возможности и названия пунктов могут различаться в разных версиях iOS. Это не универсальный автокликер для любых приложений.")
                        .font(.footnote).foregroundStyle(.secondary)
                }
            }
            .navigationTitle("Как настроить").navigationBarTitleDisplayMode(.inline)
            .toolbar { ToolbarItem(placement: .topBarTrailing) { Button("Готово") { dismiss() } } }
        }
    }
}