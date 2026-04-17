import SwiftUI
import PhotosUI

struct ContentView: View {
    @State private var selectedItems: [PhotosPickerItem] = []
    
    var body: some View {
        NavigationStack {
            VStack(spacing: 20) {
                
                Text("SnapSort")
                    .font(.largeTitle)
                    .fontWeight(.bold)
                
                Text("Find your best photos instantly")
                    .foregroundColor(.gray)
                
                PhotosPicker(
                    selection: $selectedItems,
                    maxSelectionCount: 50,
                    matching: .images
                ) {
                    Text("Select Photos")
                        .padding()
                        .frame(maxWidth: .infinity)
                        .background(Color.blue)
                        .foregroundColor(.white)
                        .cornerRadius(10)
                }
                
                if !selectedItems.isEmpty {
                    Text("\(selectedItems.count) photos selected")
                        .foregroundColor(.green)
                }
                
                Spacer()
            }
            .padding()
        }
    }
}
