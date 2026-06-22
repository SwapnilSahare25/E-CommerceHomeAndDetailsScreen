//
//  SloganView.swift
//  E-CommerceHomeScreenSwiftUI
//
//  Created by Swapnil on 20/06/26.
//

import SwiftUI

struct SloganView: View {

  var body: some View {

    Text("Discover \nYour")
      .font(.system(size: 28))
      .fontWeight(.regular)
      .foregroundStyle(Color("primaryColor"))
    + Text("Next Style!")
      .font(.system(size: 38))
      .fontWeight(.bold)
      .foregroundStyle(Color("primaryColor"))

  }
}

#Preview {
    SloganView()
}
