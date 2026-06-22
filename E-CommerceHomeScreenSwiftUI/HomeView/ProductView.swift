//
//  ProductView.swift
//  E-CommerceHomeScreenSwiftUI
//
//  Created by Swapnil on 20/06/26.
//

import SwiftUI

struct ProductView: View {

  let image: Image
  let size: CGFloat


  var body: some View {

    VStack(spacing: 15) {

      image
        .resizable()
        .frame(width: size, height: 220 * (size/210))
        .clipShape(RoundedRectangle(cornerRadius: 10, style: .continuous))

      VStack(spacing: 8) {

        Text("Cacual Shirt")
          .font(.title3)
          .fontWeight(.semibold)

        HStack(spacing: 2) {

          Text("$")
            .font(.subheadline)
            .fontWeight(.bold)
            .padding(.top, 5)

          Text("99.0")
            .font(.title2)
            .fontWeight(.bold)
        }
      }

    }
    .frame(width: size)
    .padding(.all, 10)
    .background(Color.white)
    .clipShape(RoundedRectangle(cornerRadius: 20, style: .continuous))
    .cornerRadius(60, corners: [.bottomRight])
  }
}

#Preview {
  ProductView(image: Image("shirt1"), size: 130)
}
