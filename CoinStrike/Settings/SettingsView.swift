import SwiftUI

struct SettingsView: View {
    @StateObject var settingsModel =  SettingsViewModel()
    @State var coin = UserDefaultsManager.shared.coins
    @ObservedObject private var soundManager = SoundManager.shared
    
    var body: some View {
        ZStack {
            ZStack(alignment: .top) {
                LinearGradient(colors: [Color(red: 9/255, green: 9/255, blue: 116/255),
                                        Color(red: 49/255, green: 48/255, blue: 134/255)], startPoint: .top, endPoint: .bottom)
                Image("bgMenu")
                    .resizable()
            }
            .ignoresSafeArea()
            
            VStack {
                ScrollView(showsIndicators: false) {
                    VStack(spacing: 23) {
                        Text("Settings")
                            .font(.custom("BebasNeue-Regular", size: 32))
                            .foregroundStyle(.white)
                        
                        VStack(spacing: 25) {
                            Rectangle()
                                .fill(LinearGradient(colors: [Color(red: 0/255, green: 197/255, blue: 251/255),
                                                              Color(red: 1/255, green: 91/255, blue: 231/255)], startPoint: .topLeading, endPoint: .bottomTrailing))
                                .overlay {
                                    HStack(spacing: 10) {
                                        Rectangle()
                                            .fill(Color(red: 106/255, green: 207/255, blue: 247/255))
                                            .frame(width: 40, height: 40)
                                            .overlay {
                                                Image("sound")
                                                    .resizable()
                                                    .aspectRatio(contentMode: .fit)
                                                    .frame(width: 32, height: 32)
                                            }
                                            .cornerRadius(8)
                                        
                                        VStack(alignment: .leading, spacing: 3) {
                                            Text("Sound Effect")
                                                .font(.system(size: 22))
                                                .foregroundStyle(.white)
                                            
                                            Text("Game sounds and audio")
                                                .font(.system(size: 16))
                                                .foregroundStyle(.white)
                                        }
                                        
                                        Spacer()
                                        
                                        Toggle("", isOn: $soundManager.isMusicEnabled)
                                            .toggleStyle(CustomToggleStyle())
                                            .onChange(of: soundManager.isMusicEnabled) { newValue in
                                                soundManager.toggleMusic()
                                            }

                                    }
                                    .padding(.horizontal)
                                }
                                .frame(height: 80)
                                .cornerRadius(20)
                                .padding(.horizontal)
                                .shadow(color: Color(red: 0/255, green: 197/255, blue: 251/255), radius: 5)
                            
                            Rectangle()
                                .fill(LinearGradient(colors: [Color(red: 0/255, green: 197/255, blue: 251/255),
                                                              Color(red: 1/255, green: 91/255, blue: 231/255)], startPoint: .topLeading, endPoint: .bottomTrailing))
                                .overlay {
                                    HStack(spacing: 10) {
                                        Rectangle()
                                            .fill(Color(red: 106/255, green: 207/255, blue: 247/255))
                                            .frame(width: 40, height: 40)
                                            .overlay {
                                                Image("notif")
                                                    .resizable()
                                                    .aspectRatio(contentMode: .fit)
                                                    .frame(width: 32, height: 32)
                                            }
                                            .cornerRadius(8)
                                        
                                        VStack(alignment: .leading, spacing: 3) {
                                            Text("Notifications")
                                                .font(.system(size: 22))
                                                .foregroundStyle(.white)
                                            
                                            Text("Daily rewards / updates")
                                                .font(.system(size: 16))
                                                .foregroundStyle(.white)
                                        }
                                        
                                        Spacer()
                                        
                                        Toggle("", isOn: $settingsModel.isNotification)
                                            .toggleStyle(CustomToggleStyle())
                                    }
                                    .padding(.horizontal)
                                }
                                .frame(height: 80)
                                .cornerRadius(20)
                                .padding(.horizontal)
                                .shadow(color: Color(red: 0/255, green: 197/255, blue: 251/255), radius: 5)
                            
                            Link(destination: URL(string: "https://your-support-link.com")!) {
                                Rectangle()
                                    .fill(LinearGradient(colors: [
                                        Color(red: 0/255, green: 197/255, blue: 251/255),
                                        Color(red: 1/255, green: 91/255, blue: 231/255)
                                    ], startPoint: .topLeading, endPoint: .bottomTrailing))
                                    .overlay {
                                        HStack(spacing: 10) {
                                            Rectangle()
                                                .fill(Color(red: 106/255, green: 207/255, blue: 247/255))
                                                .frame(width: 40, height: 40)
                                                .overlay {
                                                    Image("support")
                                                        .resizable()
                                                        .aspectRatio(contentMode: .fit)
                                                        .frame(width: 32, height: 32)
                                                }
                                                .cornerRadius(8)
                                            
                                            VStack(alignment: .leading, spacing: 3) {
                                                Text("Technical Support")
                                                    .font(.system(size: 22))
                                                    .foregroundStyle(.white)
                                                
                                                Text("Describe your problem")
                                                    .font(.system(size: 16))
                                                    .foregroundStyle(.white)
                                            }
                                            
                                            Spacer()
                                        }
                                        .padding(.horizontal)
                                    }
                                    .frame(height: 80)
                                    .cornerRadius(20)
                                    .padding(.horizontal)
                                    .shadow(color: Color(red: 0/255, green: 197/255, blue: 251/255), radius: 5)
                            }
                        }
                    }
                    .padding(.top)
                }
            }
        }
    }
}

#Preview {
    SettingsView()
}

struct CustomToggleStyle: ToggleStyle {
    func makeBody(configuration: Configuration) -> some View {
        HStack {
            configuration.label
            RoundedRectangle(cornerRadius: 16)
                .fill(configuration.isOn ? Color(red: 106/255, green: 207/255, blue: 247/255) : Color(red: 121/255, green: 121/255, blue: 121/255))
                .frame(width: 42, height: 22)
                .overlay(
                    Circle()
                        .fill(configuration.isOn ? Color(red: 250/255, green: 198/255, blue: 198/255) : Color(red: 176/255, green: 176/255, blue: 176/255))
                        .frame(width: 22, height: 22)
                        .offset(x: configuration.isOn ? 10 : -10)
                        .animation(.easeInOut, value: configuration.isOn)
                )
                .onTapGesture {
                    configuration.isOn.toggle()
                }
        }
        .shadow(color: .black.opacity(0.3), radius: 3)
    }
}

