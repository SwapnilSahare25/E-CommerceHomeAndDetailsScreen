//
//  SearchView.swift
//  E-CommerceHomeScreenSwiftUI
//
//  Created by Swapnil on 20/06/26.
//

import SwiftUI

struct SearchView: View {

  @Binding var searchTxtStr: String

  var body: some View {

    HStack {

      Image(systemName: "magnifyingglass")
        .padding(.trailing, 10)
        .foregroundStyle(Color("primaryColor"))

      TextField("Search something stylish", text: $searchTxtStr)
        .font(.headline)

    }
    .padding(.all, 15)
    .background(Color.white)
    .clipShape(RoundedRectangle(cornerRadius: 10, style: .continuous))
    .padding(.horizontal)

  }
}

#Preview {

  SearchView(searchTxtStr: .constant(""))
  
}
