import SwiftUI

struct ProfileSettings: View {
    @State private var nameField: String = ""
    @State private var emailField: String = ""
    var body: some View {
        NavigationStack {
            VStack(spacing: 12) {
                ZStack {
                    Circle()
                        .frame(width: 120, height: 120)
                        .foregroundStyle(Color.profileAvatar)
                    Text("SM")
                        .font(Font.system(size: 48, weight: .bold))
                        .foregroundStyle(Color.white)
                }
                Button("Change Avatar") {
                    
                }
                
                
                TextFieldViewWrapper(label: "Name", placeHolder: "Sarowar Alam", textValue: $nameField)
                TextFieldViewWrapper(label: "Email", placeHolder: "sarowar.alam@gmail.com", textValue: $emailField)
                FilledButtonWrapper(label: "Save Changes", systemImage: "checkmark", color: .accent)
                    .padding(.top)
                Spacer()
                FilledButtonWrapper(label: "Clear Data", systemImage: "trash", color: .red)
                    .padding(.bottom)
                
            }
            
            .navigationTitle("Settings")
        }

    }
}

#Preview {
    ProfileSettings()
}

struct TextFieldViewWrapper: View {
    var label: String
    var placeHolder: String
    @Binding var textValue: String
    var body: some View {
        VStack(alignment: .leading, spacing: 4) {
            Text(label)
            TextField(placeHolder, text: $textValue)
                .padding(.leading, 8)
                .frame(height: 34)
                .clipShape(RoundedRectangle(cornerRadius: 8))
                .overlay(
                    RoundedRectangle(cornerRadius: 8)
                        .stroke(Color.gray, lineWidth: 0.5)
                )
        }
        .padding(.horizontal)
    }
}


struct FilledButtonWrapper: View {
    var label: String
    var systemImage: String
    var color: Color
    var body: some View {
        Button {
            print("Tapped")
        } label: {
            Label(
                label,
                systemImage: systemImage
            )
            .font(.headline)
            .frame(maxWidth: .infinity)
            .frame(height: Constants.Height.ht26)
        }
        .buttonStyle(.borderedProminent)
        .tint(color)
        .padding(.horizontal)
    }
}

