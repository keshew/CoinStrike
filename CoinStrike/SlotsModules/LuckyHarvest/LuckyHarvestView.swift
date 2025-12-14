import SwiftUI

struct LuckyHarvestView: View {
    @StateObject var viewModel =  LuckyHarvestViewModel()
    @Environment(\.presentationMode) var presentationMode
    @ObservedObject private var soundManager = SoundManager.shared
    var body: some View {
        ZStack {
            ZStack(alignment: .top) {
                Image("bgHarvest")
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
                            .fill(.black.opacity(0.6))
                            .overlay {
                                RoundedRectangle(cornerRadius: 12)
                                    .stroke(Color.white, lineWidth: 5)
                                    .overlay {
                                        Text("WIN: \(viewModel.win)")
                                            .font(.custom("BebasNeue-Regular", size: 42))
                                            .foregroundStyle(Color.white)
                                            .offset(y: 2)
                                    }
                            }
                            .frame(width: 250, height: 70)
                            .cornerRadius(12)
                            .padding(.top)
                        
                        Rectangle()
                            .fill(.black.opacity(0.6))
                            .overlay {
                                RoundedRectangle(cornerRadius: 20)
                                    .stroke(Color.white, lineWidth: 5)
                                    .overlay {
                                        VStack(spacing: 15) {
                                            ForEach(0..<3, id: \.self) { row in
                                                HStack(spacing: 10) {
                                                    ForEach(0..<5, id: \.self) { col in
                                                        Image(viewModel.slots[row][col])
                                                            .resizable()
                                                            .aspectRatio(contentMode: .fit)
                                                            .frame(width: 45, height: 35)
                                                            .padding(.horizontal, 5)
                                                            .padding(.vertical, 8)
                                                            .background(viewModel.winningPositions.contains(where: { $0.row == row && $0.col == col }) ? .white : Color.black.opacity(0.3))
                                                            .cornerRadius(10)
                                                    }
                                                }
                                            }
                                        }
                                    }
                            }
                            .frame(width: 350, height: 220)
                            .cornerRadius(20)
                        
                        Rectangle()
                            .fill(.black.opacity(0.5))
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
                            Image("spinHarvest")
                                .resizable()
                                .aspectRatio(contentMode: .fit)
                                .frame(width: 140, height: 90)
                        }
                        .disabled(viewModel.isSpinning)
                    }
                }
            }
            
            if viewModel.win >= 2000 {
                Image("harvestWinBg")
                    .resizable()
                    .ignoresSafeArea()
                
                VStack {
                    Image("winHarvest")
                        .resizable()
                        .frame(width: 300, height: 250)
                        .aspectRatio(contentMode: .fit)
                    
                    Rectangle()
                        .fill(.white)
                        .frame(width: 300, height: 80)
                        .overlay {
                            RoundedRectangle(cornerRadius: 20)
                                .stroke(LinearGradient(colors: [Color(red: 242/255, green: 103/255, blue: 0/255),
                                                                Color(red: 254/255, green: 237/255, blue: 35/255)], startPoint: .leading, endPoint: .trailing), lineWidth: 5)
                                .overlay {
                                    Text("\(viewModel.win)")
                                        .font(.custom("BebasNeue-Regular", size: 32))
                                        .foregroundStyle(LinearGradient(colors: [Color(red: 242/255, green: 103/255, blue: 0/255),
                                                                                 Color(red: 254/255, green: 237/255, blue: 35/255)], startPoint: .leading, endPoint: .trailing))
                                        .offset(y: 5)
                                }
                        }
                        .cornerRadius(20)
                        
                    Button(action: {
                        viewModel.win = 0
                    }) {
                        Rectangle()
                            .fill(.white)
                            .frame(width: 200, height: 40)
                            .overlay {
                                RoundedRectangle(cornerRadius: 20)
                                    .stroke(LinearGradient(colors: [Color(red: 242/255, green: 103/255, blue: 0/255),
                                                                    Color(red: 254/255, green: 237/255, blue: 35/255)], startPoint: .leading, endPoint: .trailing), lineWidth: 5)
                                Text("Next")
                                    .font(.custom("BebasNeue-Regular", size: 22))
                                    .foregroundStyle(LinearGradient(colors: [Color(red: 242/255, green: 103/255, blue: 0/255),
                                                                             Color(red: 254/255, green: 237/255, blue: 35/255)], startPoint: .leading, endPoint: .trailing))
                                    .offset(y: 3)
                            }
                            .cornerRadius(20)
                    }
                    .padding(.top)
                }
            }
        }
    }
}

#Preview {
    LuckyHarvestView()
}

