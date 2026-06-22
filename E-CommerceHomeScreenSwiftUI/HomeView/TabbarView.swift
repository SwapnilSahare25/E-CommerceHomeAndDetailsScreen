//
//  TabbarView.swift
//  E-CommerceHomeScreenSwiftUI
//
//  Created by Swapnil on 20/06/26.
//

import SwiftUI

struct TabbarView: View {

  var body: some View {


    HStack {

      TabbarItem(image: Image("homeIcon1"), action: {})
      TabbarItem(image: Image("heartIcon1"), action: {})
      TabbarItem(image: Image("chatIcon1"), action: {})
      TabbarItem(image: Image("cartIcon1"), action: {})
    }
    .padding()
    .background(Color.white)
    .clipShape(RoundedRectangle(cornerRadius: 15, style: .continuous))
    .padding(.horizontal)
    .shadow(color: Color.blue.opacity(0.15), radius: 8, x: 2, y: 6)

  }
}

struct TabbarItem: View {

  let image: Image
  let action: () -> Void

  var body: some View {

    Button(action: {

    }, label: {
      image
        .frame(maxWidth: .infinity)
    })

  }
}

#Preview {
    TabbarView()
}
