//
//  listingsCell.swift
//  TheGoodCorner
//
//  Created by Hedi Tnani on 28/12/2026.
//
import SwiftUI

struct listingsCell: View {
    
    var listingItem: Items
    var Categories : [Categorie]
    @State var categoryName = ""
    @State var imageName = ""
    //https://picsum.photos/200/300
    
    var body: some View {
        VStack(spacing: 5){
            HStack{
                VStack{
                    AsyncImage(url: URL(string: imageName)) { phase in
                        switch phase {
                        case .empty:
                            ProgressView()
                                .frame(alignment: .center)
                                .scaleEffect(0.5)
                        case .success(let image):
                            image.resizable().frame(width: 40, height: 40).cornerRadius(10)
                        case .failure(let erreur):
                            Image(systemName: "exclamationmark.triangle")
                                .frame(width: 40, height: 40)
                                .background(.gray)
                                .cornerRadius(10)
                                .onAppear {
                                    print(erreur.localizedDescription.description)
                                }
                        @unknown default:
                            EmptyView()
                        }
                    }
                    Spacer()
                }
                
                VStack{
                    Text(categoryName)
                        .font(.system(size: 14, weight: .regular, design: .default))
                    Spacer()
                }
                
                Spacer()
                
                VStack{
                    Text("\(listingItem.price)"+"$")
                        .font(.system(size: 14, weight: .regular, design: .default))
                    Spacer()
                }
                
            }
            
            HStack{
                VStack{
                    Text(listingItem.title)
                        .font(.system(size: 12, weight: .regular, design: .default))
                    Spacer()
                }
                
                Spacer()
                
            }
            
            HStack{
                Spacer()
                VStack{
                    Text(listingItem.isUrgent == true ? "urgent" : "pas urgent")
                        .foregroundColor(listingItem.isUrgent == true ? Color.red : Color.green)
                    Spacer()
                }
            }
        }
        .padding()
        .overlay(
                RoundedRectangle(cornerRadius: 10)
                    .stroke(Color.gray, lineWidth: 1)
        )
        .padding(.leading, 1)
        .padding(.trailing, 1)
        .padding(.top, 5)
        .onAppear {
            imageName = "http://localhost:8080"+listingItem.imagesUrl.small
            for element in Categories{
                if element.id == listingItem.categoryId{
                    categoryName = element.name
                }
            }
        }
    }
}
