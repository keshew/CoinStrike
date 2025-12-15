import SwiftUI
import PhotosUI

struct ProfileView: View {
    @StateObject var profileModel =  ProfileViewModel()
    @State var coin = UserDefaultsManager.shared.coins
    @ObservedObject private var soundManager = SoundManager.shared
    @State private var showingNameAlert = false
    @State private var playerNameInput = ""
    @State private var profileImageData: Data?
    @State private var showingImagePicker = false
    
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
                        Text("Profile")
                            .font(.custom("BebasNeue-Regular", size: 32))
                            .foregroundStyle(.white)
                        
                        VStack {
                            Button(action: {
                                showingImagePicker = true
                            }) {
                                ZStack(alignment: .bottomTrailing) {
                                    Group {
                                        if let data = UserDefaultsManager.shared.profileImageData ?? profileImageData,
                                           let uiImage = UIImage(data: data) {
                                            Image(uiImage: uiImage)
                                                .resizable()
                                                .aspectRatio(contentMode: .fill)
                                                .frame(width: 150, height: 150)
                                                .clipShape(RoundedRectangle(cornerRadius: 20))
                                        } else {
                                            Rectangle()
                                                .fill(Color(red: 241/255, green: 242/255, blue: 246/255))
                                                .overlay {
                                                    VStack {
                                                        Image("addImg")
                                                            .resizable()
                                                            .frame(width: 50, height: 50)
                                                        Text("Add a photo")
                                                            .font(.system(size: 16))
                                                            .foregroundStyle(Color(red: 61/255, green: 77/255, blue: 153/255))
                                                    }
                                                }
                                                .frame(width: 150, height: 150)
                                                .cornerRadius(20)
                                        }
                                    }
                                    Image("plus")
                                        .resizable()
                                        .frame(width: 30, height: 30)
                                        .padding(5)
                                        .shadow(radius: 3)
                                }
                            }
                            .sheet(isPresented: $showingImagePicker) {
                                PhotoPicker(imageData: $profileImageData)
                                    .ignoresSafeArea()
                            }
                            .onChange(of: profileImageData) { newData in
                                if let data = newData {
                                    UserDefaultsManager.shared.profileImageData = data
                                }
                            }

                            HStack {
                                Text(UserDefaultsManager.shared.playerName)
                                    .font(.system(size: 30))
                                    .lineLimit(1)
                                    .minimumScaleFactor(0.6)
                                    .foregroundStyle(.white)
                                
                                Button(action: {
                                    playerNameInput = UserDefaultsManager.shared.playerName
                                    showingNameAlert = true
                                }) {
                                    Image("edit")
                                        .resizable()
                                        .frame(width: 22, height: 22)
                                }
                            }
                            .alert("Edit Player Name", isPresented: $showingNameAlert) {
                                TextField("Enter name", text: $playerNameInput)
                                    .textInputAutocapitalization(.words)
                                
                                Button("Save") {
                                    UserDefaultsManager.shared.playerName = playerNameInput
                                    showingNameAlert = false
                                }
                                .disabled(playerNameInput.trimmingCharacters(in: .whitespaces).isEmpty)
                                
                                Button("Cancel", role: .cancel) { }
                            }
                            .font(.system(size: 18))

                        }
                        
                        VStack(spacing: 25) {
                            HStack(spacing: 20) {
                                Rectangle()
                                    .fill(LinearGradient(colors: [Color(red: 0/255, green: 197/255, blue: 251/255),
                                                                  Color(red: 1/255, green: 91/255, blue: 231/255)], startPoint: .topLeading, endPoint: .bottomTrailing))
                                    .overlay {
                                        VStack(spacing: 3) {
                                            HStack {
                                                Image("totalWin")
                                                    .resizable()
                                                    .aspectRatio(contentMode: .fit)
                                                    .frame(width: 24, height: 24)
                                                
                                                Text("Total wins")
                                                    .font(.custom("BebasNeue-Regular", size: 16))
                                                    .foregroundStyle(.white)
                                            }
                                            
                                            Text("\(UserDefaultsManager.shared.totalWins)")
                                                .font(.custom("BebasNeue-Regular", size: 36))
                                                .foregroundStyle(.white)
                                        }
                                    }
                                    .frame(height: 100)
                                    .cornerRadius(20)
                                    .shadow(color: Color(red: 0/255, green: 197/255, blue: 251/255), radius: 5)
                                
                                Rectangle()
                                    .fill(LinearGradient(colors: [Color(red: 0/255, green: 197/255, blue: 251/255),
                                                                  Color(red: 1/255, green: 91/255, blue: 231/255)], startPoint: .topLeading, endPoint: .bottomTrailing))
                                    .overlay {
                                        VStack(spacing: 3) {
                                            HStack {
                                                Image("coins")
                                                    .resizable()
                                                    .aspectRatio(contentMode: .fit)
                                                    .frame(width: 24, height: 24)
                                                
                                                Text("Balance")
                                                    .font(.custom("BebasNeue-Regular", size: 16))
                                                    .foregroundStyle(.white)
                                            }
                                            
                                            Text("\(UserDefaultsManager.shared.coins)")
                                                .font(.custom("BebasNeue-Regular", size: 36))
                                                .foregroundStyle(.white)
                                        }
                                    }
                                    .frame(height: 100)
                                    .cornerRadius(20)
                                    .shadow(color: Color(red: 0/255, green: 197/255, blue: 251/255), radius: 5)
                            }
                            .padding(.horizontal)
                            
                            HStack(spacing: 20) {
                                Rectangle()
                                    .fill(LinearGradient(colors: [Color(red: 0/255, green: 197/255, blue: 251/255),
                                                                  Color(red: 1/255, green: 91/255, blue: 231/255)], startPoint: .topLeading, endPoint: .bottomTrailing))
                                    .overlay {
                                        VStack(spacing: 3) {
                                            HStack {
                                                Image("biggestWin")
                                                    .resizable()
                                                    .aspectRatio(contentMode: .fit)
                                                    .frame(width: 24, height: 24)
                                                
                                                Text("Biggest Win")
                                                    .font(.custom("BebasNeue-Regular", size: 16))
                                                    .foregroundStyle(.white)
                                            }
                                            
                                            Text("\(UserDefaultsManager.shared.maxWinAmount)$")
                                                .font(.custom("BebasNeue-Regular", size: 36))
                                                .foregroundStyle(.white)
                                        }
                                    }
                                    .frame(height: 100)
                                    .cornerRadius(20)
                                    .shadow(color: Color(red: 0/255, green: 197/255, blue: 251/255), radius: 5)
                                
                                Rectangle()
                                    .fill(LinearGradient(colors: [Color(red: 0/255, green: 197/255, blue: 251/255),
                                                                  Color(red: 1/255, green: 91/255, blue: 231/255)], startPoint: .topLeading, endPoint: .bottomTrailing))
                                    .overlay {
                                        VStack(spacing: 3) {
                                            HStack {
                                                Image("winRate")
                                                    .resizable()
                                                    .aspectRatio(contentMode: .fit)
                                                    .frame(width: 24, height: 24)
                                                
                                                Text("Win Rate")
                                                    .font(.custom("BebasNeue-Regular", size: 16))
                                                    .foregroundStyle(.white)
                                            }
                                            
                                            Text("\(String(format: "%.1f", UserDefaultsManager.shared.winRate))%")
                                                .font(.custom("BebasNeue-Regular", size: 36))
                                                .foregroundStyle(.white)
                                        }
                                    }
                                    .frame(height: 100)
                                    .cornerRadius(20)
                                    .shadow(color: Color(red: 0/255, green: 197/255, blue: 251/255), radius: 5)
                            }
                            .padding(.horizontal)
                        }

                    }
                    .padding(.top)
                }
            }
        }
    }
}

#Preview {
    ProfileView()
}

extension UserDefaultsManager {
    var playerName: String {
        get { defaults.string(forKey: "playerName") ?? "Player name" }
        set {
            defaults.set(newValue.trimmingCharacters(in: .whitespaces), forKey: "playerName")
            objectWillChange.send()
        }
    }
}

import SwiftUI
import PhotosUI

struct PhotoPicker: UIViewControllerRepresentable {
    @Binding var imageData: Data?
    
    func makeUIViewController(context: Context) -> PHPickerViewController {
        var config = PHPickerConfiguration()
        config.filter = .images
        config.selectionLimit = 1
        
        let picker = PHPickerViewController(configuration: config)
        picker.delegate = context.coordinator
        return picker
    }
    
    func updateUIViewController(_ uiViewController: PHPickerViewController, context: Context) {}
    
    func makeCoordinator() -> Coordinator {
        Coordinator(self)
    }
    
    class Coordinator: NSObject, PHPickerViewControllerDelegate {
        let parent: PhotoPicker
        
        init(_ parent: PhotoPicker) {
            self.parent = parent
        }
        
        func picker(_ picker: PHPickerViewController, didFinishPicking results: [PHPickerResult]) {
            picker.dismiss(animated: true)
            
            guard let item = results.first else { return }
            
            item.itemProvider.loadObject(ofClass: UIImage.self) { image, error in
                DispatchQueue.main.async {
                    guard let image = image as? UIImage,
                          let data = image.jpegData(compressionQuality: 0.8) else { return }
                    self.parent.imageData = data
                }
            }
        }
    }
}
