import SwiftUI

struct TabBarView: View {
    @State private var selectedTab: CustomTabBar.TabType = .Menu
    
    var body: some View {
        ZStack(alignment: .bottom) {
            VStack {
                if selectedTab == .Menu {
                    MenuView(selectedTab: $selectedTab)
                } else if selectedTab == .Slots {
                    SlotsGamesView()
                } else if selectedTab == .Crash {
                    CrashGamesView()
                } else if selectedTab == .Profile {
                    ProfileView()
                } else if selectedTab == .Settings {
                    SettingsView()
                }
            }
            .frame(maxHeight: .infinity)
            .safeAreaInset(edge: .bottom) {
                Color.clear.frame(height: 0)
            }
            
            CustomTabBar(selectedTab: $selectedTab)
        }
        .ignoresSafeArea(.keyboard)
        .navigationBarBackButtonHidden(true)
    }
}

#Preview {
    TabBarView()
}

struct CustomTabBar: View {
    @Binding var selectedTab: TabType
    
    enum TabType: Int {
        case Menu
        case Slots
        case Crash
        case Profile
        case Settings
    }
    
    var body: some View {
        ZStack(alignment: .bottom) {
            ZStack(alignment: .top) {
                Rectangle()
                    .fill(.white)
                    .frame(height: 110)
                    .edgesIgnoringSafeArea(.bottom)
                
                Rectangle()
                    .fill(Color(red: 177/255, green: 125/255, blue: 216/255))
                    .frame(height: 1)
                    .edgesIgnoringSafeArea(.top)
            }
            .offset(y: 35)
            
            HStack(spacing: 0) {
                TabBarItem(imageName: "tab1", tab: .Menu, selectedTab: $selectedTab)
                TabBarItem(imageName: "tab2", tab: .Slots, selectedTab: $selectedTab)
                TabBarItem(imageName: "tab3", tab: .Crash, selectedTab: $selectedTab)
                TabBarItem(imageName: "tab4", tab: .Profile, selectedTab: $selectedTab)
                TabBarItem(imageName: "tab5", tab: .Settings, selectedTab: $selectedTab)
            }
            .padding(.top, 10)
            .frame(height: 60)
        }
    }
}

struct TabBarItem: View {
    let imageName: String
    let tab: CustomTabBar.TabType
    @Binding var selectedTab: CustomTabBar.TabType
    
    var body: some View {
        Button(action: {
            selectedTab = tab
        }) {
            if tab == selectedTab {
                Rectangle()
                    .fill(Color(red: 223/255, green: 130/255, blue: 6/255))
                    .overlay {
                        VStack(spacing: -10) {
                            Image(selectedTab == tab ? imageName + "Picked" : imageName)
                                .resizable()
                                .aspectRatio(contentMode: .fit)
                                .frame(width: 52, height: 52)
                            
                            Text("\(tab)")
                                .font(.system(size: 16))
                                .foregroundStyle(.white)
                        }
                        .offset(y: -5)
                    }
                    .frame(width: 65, height: 65)
                    .cornerRadius(12)
                    .frame(maxWidth: .infinity)
                    
            } else {
                VStack(spacing: -10) {
                    Image(selectedTab == tab ? imageName + "Picked" : imageName)
                        .resizable()
                        .aspectRatio(contentMode: .fit)
                        .frame(width: 52, height: 52)
                    
                    Text("\(tab)")
                        .font(.system(size: 16))
                        .foregroundStyle(Color(red: 223/255, green: 130/255, blue: 6/255))
                }
                .frame(maxWidth: .infinity)
                .offset(y: -5)
            }
        }
    }
}
