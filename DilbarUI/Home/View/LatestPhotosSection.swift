//
//  LatestPhotosSection.swift
//  DilbarUI
//
//  Created by Aditya Sharma on 18/12/25.
//

import SwiftUI
import PhotosUI

struct LatestPhotosView: View {

    @State private var selectedItems: [PhotosPickerItem] = []
    @State private var selectedImages: [UIImage] = []

    let photos: [String]

    var body: some View {
        VStack(alignment: .leading, spacing: 12) {

            HStack {
                Text("Latest Photos")
                    .font(.headline)

                Spacer()

                PhotosPicker(
                    selection: $selectedItems,
                    maxSelectionCount: 5,
                    matching: .images
                ) {
                    Text("Upload Photos")
                        .padding(.horizontal, 10)
                        .padding(.vertical, 8)
                        .background(Color.pink)
                        .foregroundColor(.white)
                        .cornerRadius(10)
                }
            }

            ScrollView(.horizontal, showsIndicators: false) {
                HStack(spacing: 16) {

                    // 🔹 Newly selected photos
                    ForEach(selectedImages, id: \.self) { image in
                        Image(uiImage: image)
                            .resizable()
                            .scaledToFill()
                            .frame(width: 120, height: 150)
                            .clipped()
                            .cornerRadius(16)
                    }

                    // 🔹 Existing photos (URLs)
                    ForEach(photos, id: \.self) { url in
                        PhotoCardView(imageURL: url, showDelete: true)
                    }
                }
            }
        }
        .padding()
        .onChange(of: selectedItems) { newItems in
            loadImages(from: newItems)
        }
    }
}

extension LatestPhotosView {

    func loadImages(from items: [PhotosPickerItem]) {
        selectedImages.removeAll()

        for item in items {
            Task {
                if let data = try? await item.loadTransferable(type: Data.self),
                   let image = UIImage(data: data) {

                    await MainActor.run {
                        selectedImages.append(image)
                    }
                }
            }
        }
    }
}
struct PhotoCardView: View {

    let imageURL: String
    let showDelete: Bool

    var body: some View {
        ZStack(alignment: .topTrailing) {

            AsyncImage(url: URL(string: imageURL)) { image in
                image
                    .resizable()
                    .scaledToFill()
            } placeholder: {
                Color.gray.opacity(0.3)
            }
            .frame(width: 120, height: 150)
            .clipped()
            .cornerRadius(16)

            if showDelete {
                Image(systemName: "trash")
                    .padding(8)
                    .background(Color.black.opacity(0.5))
                    .clipShape(Circle())
                    .foregroundColor(.white)
                    .padding(8)
            }
        }
    }
}


