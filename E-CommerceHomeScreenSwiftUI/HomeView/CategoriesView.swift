//
//  CategoriesView.swift
//  E-CommerceHomeScreenSwiftUI
//
//  Created by Swapnil on 20/06/26.
//

import SwiftUI

struct CategoriesView: View {

  let isActive: Bool
  let text: String

  var body: some View {

    VStack(alignment: .leading, content: {

      Text(text)
        .font(.system(size: 20))
        .fontWeight(isActive ? .bold : .medium)
        .frame(minWidth: 80)
        .padding(.all ,15)


        .foregroundStyle(isActive ? .white : Color("primaryColor"))
        .background(isActive ? .black : Color("secondaryColor"))
        .clipShape(RoundedRectangle(cornerRadius: 10, style: .continuous))


    })
    .padding(.trailing, 5)

  }

}


#Preview {
  CategoriesView(isActive: false, text: "All")
}
