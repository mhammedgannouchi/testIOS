//
//  DetailsView.swift
//  TheGoodCorner
//
//  Created by Hedi Tnani on 28/12/2026.
//
import SwiftUI

struct DetailsView: View {
    
    var listingItem: Items
    var Categories : [Categorie]
    @Binding var showDetails: Bool
    @State var categoryName = ""
    @State var imageName = ""
    
    var body: some View {
        VStack{
            HStack{
                Spacer()
                Image(systemName: "xmark")
                    .foregroundColor(Color.black)
                    .padding(.top, 10)
                    .padding(.bottom, 10)
                    .contentShape(Rectangle())
                    .onTapGesture {
                        showDetails = false
                    }
            }
            
            AsyncImage(url: URL(string: imageName)) { phase in
                switch phase {
                case .empty:
                    ProgressView()
                        .frame(alignment: .center)
                        .scaleEffect(0.5)
                case .success(let image):
                    image
                        .resizable()
                        .frame(height: 175)
                        .frame(width: 200)
                        .cornerRadius(10)
                case .failure:
                    Image(systemName: "photo")
                        .resizable()
                        .renderingMode(.template)
                        .foregroundColor(Color("LightGray"))
                        .frame(width: 200, height: 175)
                        .cornerRadius(10)
                @unknown default:
                    EmptyView()
                }
            }
                
                
            HStack{
                Text(listingItem.isUrgent == true ? "Urgent" : "Pas Urgent")
                    .font(.system(size: 14))
                    .fontWeight(.regular)
                    .foregroundColor(listingItem.isUrgent == true ? Color.red : Color.green)
                Spacer()
                Text("\(listingItem.price)"+"$")
                    .font(.system(size: 14))
                    .fontWeight(.regular)
            }
            .padding(.top, 5)
            .padding(.bottom, 3)
            
            HStack{
                Text(listingItem.title)
                    .font(.system(size: 14))
                    .bold()
                Spacer()
            }
            
            Rectangle()
                .frame(height: 1)
                .padding(.top, 5)
                .padding(.bottom, 5)
                .padding(.horizontal, 0)
                .foregroundColor(Color.gray)
    
            ScrollView {
                Text(listingItem.description)
                    .font(.system(size: 12))
                    .fontWeight(.light)
                    .padding(.bottom, 10)
            }
            
        }
        .padding(.leading, 15)
        .padding(.trailing, 15)
        .frame(width: 250, height: 400)
        .background(.white)
        .cornerRadius(20)
        .onAppear {
            imageName = "http://localhost:8080"+listingItem.imagesUrl.thumb
            for element in Categories{
                if element.id == listingItem.categoryId{
                    categoryName = element.name
                }
            }
        }

            
    }
}
