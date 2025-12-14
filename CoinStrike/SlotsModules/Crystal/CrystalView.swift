import SwiftUI

struct CrystalView: View {
    @StateObject var viewModel =  CrystalViewModel()
    @Environment(\.presentationMode) var presentationMode
    @ObservedObject private var soundManager = SoundManager.shared
    var body: some View {
        ZStack {
            ZStack(alignment: .top) {
                LinearGradient(colors: [Color(red: 9/255, green: 9/255, blue: 116/255),
                                        Color(red: 49/255, green: 48/255, blue: 134/255)], startPoint: .top, endPoint: .bottom)
                Image("bgMenu")
                    .resizable()
                
                Rectangle()
                    .fill(LinearGradient(colors: [Color(red: 45/255, green: 45/255, blue: 184/255),
                                                  Color(red: 20/255, green: 20/255, blue: 83/255)], startPoint: .leading, endPoint: .trailing))
                    .frame(height: 120)
            }
            .ignoresSafeArea()
            
            VStack {
                HStack(spacing: 35) {
                    Button(action: {
                        NotificationCenter.default.post(name: Notification.Name("RefreshData"), object: nil)
                        presentationMode.wrappedValue.dismiss()
                    }) {
                        Circle()
                            .stroke(.white, lineWidth: 1.5)
                            .overlay {
                                Image(systemName: "arrow.left")
                                    .font(.custom("BebasNeue-Regular", size: 14))
                                    .foregroundStyle(.white)
                            }
                            .frame(width: 34, height: 34)
                    }
                    
                    Spacer()
                    
                    Button(action: {
                        soundManager.toggleMusic()
                    }) {
                        Circle()
                            .stroke(.white, lineWidth: 1.5)
                            .overlay {
                                Image(systemName: soundManager.isMusicEnabled ? "speaker.wave.3.fill" : "speaker.fill")
                                    .font(.custom("BebasNeue-Regular", size: 14))
                                    .foregroundStyle(.white)
                            }
                            .frame(width: 34, height: 34)
                    }
                    
                    ZStack(alignment: .leading) {
                        Rectangle()
                            .fill(.white)
                            .overlay {
                                Text("\(viewModel.coin)")
                                    .foregroundStyle(LinearGradient(colors: [Color(red: 248/255, green: 54/255, blue: 1/255),
                                                                  Color(red: 250/255, green: 212/255, blue: 36/255)], startPoint: .leading, endPoint: .trailing))
                                    .font(.custom("BebasNeue-Regular", size: 22))
                                    .offset(x: 8, y: 1)
                            }
                            .frame(width: 80, height: 30)
                            .cornerRadius(20)
                        
                        Image("coins")
                            .resizable()
                            .frame(width: 39, height: 39)
                            .offset(x: -10)
                    }
                }
                .padding(.horizontal)
                .padding(.top, UIScreen.main.bounds.width > 700 ? 50 : 5)
                
                ScrollView(showsIndicators: false) {
                    VStack(spacing: 23) {
                        Rectangle()
                            .fill(LinearGradient(colors: [Color(red: 3/255, green: 3/255, blue: 68/255),
                                                          Color(red: 9/255, green: 9/255, blue: 116/255)], startPoint: .top, endPoint: .bottom))
                            .overlay {
                                RoundedRectangle(cornerRadius: 20)
                                    .stroke(Color(red: 237/255, green: 222/255, blue: 124/255), lineWidth: 5)
                                    .overlay {
                                        ZStack {
                                            HStack(spacing: 115) {
                                                ForEach(0..<2, id: \.self) { index in
                                                    Rectangle()
                                                        .fill(Color(red: 237/255, green: 222/255, blue: 124/255))
                                                        .frame(width: 3, height: 300)
                                                }
                                            }
                                            
                                            VStack(spacing: 10) {
                                                ForEach(0..<3, id: \.self) { row in
                                                    HStack(spacing: 25) {
                                                        ForEach(0..<3, id: \.self) { col in
                                                            Image(viewModel.slots[row][col])
                                                                .resizable()
                                                                .aspectRatio(contentMode: .fit)
                                                                .frame(width: 85, height: 80)
                                                                .padding(.horizontal, 5)
                                                                .shadow(
                                                                    color: viewModel.winningPositions.contains(where: { $0.row == row && $0.col == col }) ? Color.yellow : .clear,
                                                                    radius: viewModel.isSpinning ? 0 : 25
                                                                )
                                                        }
                                                    }
                                                }
                                            }
                                        }
                                    }
                            }
                            .frame(width: 350, height: 300)
                            .cornerRadius(20)
                            .padding(.top)
                        
                        Rectangle()
                            .fill(LinearGradient(colors: [Color(red: 3/255, green: 3/255, blue: 68/255),
                                                          Color(red: 9/255, green: 9/255, blue: 116/255)], startPoint: .top, endPoint: .bottom))
                            .overlay {
                                RoundedRectangle(cornerRadius: 20)
                                    .stroke(LinearGradient(colors: [Color(red: 242/255, green: 103/255, blue: 0/255),
                                                                    Color(red: 254/255, green: 237/255, blue: 35/255)], startPoint: .leading, endPoint: .trailing), lineWidth: 8)
                                    .overlay {
                                        HStack(alignment: .bottom, spacing: 20) {
                                            Button(action: {
                                                if viewModel.bet >= 100 {
                                                    viewModel.bet -= 50
                                                }
                                            }) {
                                                Circle()
                                                    .stroke(Color(red: 242/255, green: 103/255, blue: 0/255), lineWidth: 3)
                                                    .overlay {
                                                        Text("-")
                                                            .font(.custom("BebasNeue-Regular", size: 42))
                                                            .foregroundStyle(Color(red: 244/255, green: 163/255, blue: 54/255))
                                                            .offset(y: 3)
                                                    }
                                                    .frame(width: 34, height: 34)
                                            }
                                            
                                            VStack(spacing: 5) {
                                                Text("Select Bet")
                                                    .foregroundStyle(LinearGradient(colors: [Color(red: 242/255, green: 103/255, blue: 0/255),
                                                                                             Color(red: 254/255, green: 237/255, blue: 35/255)], startPoint: .leading, endPoint: .trailing))
                                                    .font(.custom("BebasNeue-Regular", size: 22))
                                                
                                                Rectangle()
                                                    .fill(.white)
                                                    .overlay {
                                                        Text("\(viewModel.bet)")
                                                            .foregroundStyle(.black)
                                                            .font(.custom("BebasNeue-Regular", size: 22))
                                                            .offset(y: 1)
                                                    }
                                                    .frame(width: 190, height: 35)
                                                    .cornerRadius(20)
                                            }
                                            
                                            Button(action: {
                                                if (viewModel.bet + 50) <= viewModel.coin {
                                                    viewModel.bet += 50
                                                }
                                            }) {
                                                Circle()
                                                    .stroke(Color(red: 242/255, green: 103/255, blue: 0/255), lineWidth: 3)
                                                    .overlay {
                                                        Text("+")
                                                            .font(.custom("BebasNeue-Regular", size: 42))
                                                            .foregroundStyle(Color(red: 244/255, green: 163/255, blue: 54/255))
                                                            .offset(y: 3)
                                                    }
                                                    .frame(width: 34, height: 34)
                                            }
                                        }
                                    }
                            }
                            .frame(width: 350, height: 100)
                            .cornerRadius(20)
                        
                        Button(action: {
                            if viewModel.coin >= viewModel.bet {
                                viewModel.spin()
                            }
                        }) {
                            Image("spin")
                                .resizable()
                                .aspectRatio(contentMode: .fit)
                                .frame(width: 140, height: 90)
                        }
                        .disabled(viewModel.isSpinning)
                    }
                }
            }
            
            if viewModel.win >= 1000 {
                Image("coinsBg")
                    .resizable()
                    .ignoresSafeArea()
                
                VStack {
                    Image("winCrustal")
                        .resizable()
                        .frame(width: 300, height: 250)
                        .aspectRatio(contentMode: .fit)
                    
                    Rectangle()
                        .fill(LinearGradient(colors: [Color(red: 4/255, green: 213/255, blue: 255/255),
                                                      Color(red: 0/255, green: 136/255, blue: 254/255)], startPoint: .top, endPoint: .bottom))
                        .frame(width: 300, height: 80)
                        .overlay {
                            Text("\(viewModel.win)")
                                .font(.custom("BebasNeue-Regular", size: 32))
                                .foregroundStyle(.white)
                                .offset(y: 5)
                        }
                        .cornerRadius(20)
                        .shadow(color: Color(red: 9/255, green: 116/255, blue: 152/255), radius: 0, y: 2)
                        
                    Button(action: {
                        viewModel.win = 0
                    }) {
                        Rectangle()
                            .fill(LinearGradient(colors: [Color(red: 4/255, green: 213/255, blue: 255/255),
                                                          Color(red: 0/255, green: 136/255, blue: 254/255)], startPoint: .top, endPoint: .bottom))
                            .frame(width: 200, height: 40)
                            .overlay {
                                Text("Next")
                                    .font(.custom("BebasNeue-Regular", size: 22))
                                    .foregroundStyle(.white)
                                    .offset(y: 3)
                            }
                            .cornerRadius(20)
                            .shadow(color: Color(red: 9/255, green: 116/255, blue: 152/255), radius: 0, y: 2)
                    }
                    .padding(.top)
                }
            }
        }
    }
}

#Preview {
    CrystalView()
}

