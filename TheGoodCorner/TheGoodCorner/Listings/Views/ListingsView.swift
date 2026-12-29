//
//  ListingsView.swift
//  TheGoodCorner
//
//  Created by Hedi Tnani on 28/12/2026.
//
import SwiftUI

struct ListingsView: View {
    
    @State var tab = [Items]()
    @State var Categories = [Categorie]()
    @State var ItemsToShow = [Items]()
    
    @State var hasMore = false
    
    @State var page = 1
    
    @State var CatId = 0
    
    @State var value = "Tous"
    
    @State var ShowCatMenu = false
    
    @State var apiHasFail = false
    
    @State var apiIsProcessing = false
    
    @State var showloader = false
    @State var categoriesTab = ["Tous"]
    
    @State var showDetais = false
    @State var ItemToShowDetails = Items(id: 0, categoryId: 0, title: "", isUrgent: false, price: 0, description: "", creationDate: "", imagesUrl: ImagesUrl(small: "", thumb: ""))
    
    var body: some View {
        ZStack{
            VStack {
                if showloader && page == 1 {
                    VStack{
                        Spacer()
                        HStack{
                            Spacer()
                            ProgressView()
                                .scaleEffect(1)
                            Spacer()
                        }
                        Spacer()
                    }
                    
                }
                else{
                    HStack(spacing: 10){
                        Image("FilterIcon")
                            .foregroundColor(.black)
                        Text(value)
                            .foregroundColor(.black)
                            .bold()
                            .font(.system(size: 16))
                        Spacer()
                        if ShowCatMenu == true {
                            Image("DownArrow")
                                .rotationEffect(.degrees(180))
                        } else {
                            Image("DownArrow")
                        }
                    }
                    .padding()
                    .frame(height: 50)
                    .overlay(
                            RoundedRectangle(cornerRadius: 3)
                                .stroke(.black, lineWidth: 1)
                    )
                    .contentShape(Rectangle())
                    .onTapGesture {
                        ShowCatMenu.toggle()
                    }
                    ScrollView{
                        VStack{
                            ForEach(ItemsToShow, id: \.id){ client in
                                listingsCell(listingItem: client, Categories: Categories)
                                    .contentShape(Rectangle())
                                    .onTapGesture {
                                        ItemToShowDetails = client
                                        showDetais = true
                                    }
                            }
                            
                        }
                        .background(.white)
                        .padding(.top, 10)
                        .padding(.bottom, 15)
                        
                        if hasMore && apiIsProcessing == false && ItemsToShow.count > 0 && value == "Tous"{
                            Text("Plus")
                                .onTapGesture {
                                    page+=1
                                    loadData()
                                }
                        }
                        
                        if hasMore && apiIsProcessing == true{
                            HStack{
                                Spacer()
                                ProgressView()
                                    .scaleEffect(1)
                                Spacer()
                            }
                        }
                        
                        if apiIsProcessing == false && ItemsToShow.count == 0{
                            Text("Aucun resultat pour cette categorie.")
                        }
                        if apiHasFail{
                            Text("Une erreur c'est produite")
                                .foregroundColor(.red)
                            Button {
                                tab.removeAll()
                                ItemsToShow.removeAll()
                                value = "Tous"
                                loadCategories()
                                loadData()
                            } label: {
                                Text("Reesayer")
                                    .padding()
                            }
                        }
                    }
                }
                
                Spacer()
            }
            .onAppear(perform: {
                loadCategories()
                loadData()
            })
            .padding()
            .background(.white)
            
            if ShowCatMenu == true{
                VStack{
                    ScrollView{
                        VStack{
                            ForEach(categoriesTab, id: \.self){ client in
                                VStack{
                                    HStack{
                                        Text(client)
                                            .foregroundColor(.black)
                                            .padding(.top, 5)
                                            .padding(.leading, 10)
                                            Spacer()
                                    }
                                    .contentShape(Rectangle())
                                    .onTapGesture {
                                        self.value = client
                                        ItemsToShow.removeAll()
                                        if client == "Tous"{
                                            ItemsToShow = tab
                                        }
                                        else{
                                            ItemsToShow.removeAll()
                                            for element in Categories{
                                                if client == element.name{
                                                    CatId = element.id
                                                }
                                            }
                                            for element in tab{
                                                if CatId == element.categoryId{
                                                    ItemsToShow.append(element)
                                                }
                                            }
                                        }
                                        ShowCatMenu = false
                                    }
                                    
                                    
                                    if client != categoriesTab[categoriesTab.count - 1]{
                                        Divider()
                                            .padding(.leading, 15)
                                            .padding(.trailing, 15)
                                    }
                                    
                                }
                            }
                            
                        }
                        .background(.white)
                        .padding(.top, 10)
                        .padding(.bottom, 15)
                    }
                    .frame(height: 160)
                    .background(.white)
                    .overlay(
                            RoundedRectangle(cornerRadius: 3)
                                .stroke(Color.gray, lineWidth: 1)
                    )
                    .padding(.top, 55)
                    Spacer()
                }
                .padding()
            }

            if showDetais{
                VStack{
                    HStack{
                        Spacer()
                        Text("")
                        Spacer()
                    }
                    Spacer()
                    Text("")
                }
                .background(Color.black)
                .opacity(0.5)
                VStack{
                    Spacer()
                    DetailsView(listingItem: ItemToShowDetails, Categories: Categories, showDetails: $showDetais)
                    Spacer()
                }

            }
        }
    }
    
    func loadData() {
        apiHasFail = false
        apiIsProcessing = true
        showloader = true
                guard let url = URL(string: "http://localhost:8080/listings?page=\(page)&limit=20") else {
                    print("Your API end point is Invalid")
                    showloader = false
                    apiIsProcessing = false
                    return
                }
                let request = URLRequest(url: url)
                print("hello1")
        
                URLSession.shared.dataTask(with: request) { data, response, error in
                    if let data = data {
        
                        var json: [String: Any]!
                        do {
                            json = try JSONSerialization.jsonObject(with: data, options: .mutableContainers) as? [String: Any]
                            hasMore = json["has_more"] as! Bool
                            let test = json["items"] as! [Any]
                            for i in 0 ..< test.count {
                                let value = test[i] as? [String:Any]
                                
                                let img = value?["images_url"] as? [String:Any]
                                
                                let newitem = Items(id: value?["id"] as? Int ?? 0, categoryId: value?["category_id"] as? Int ?? 0, title: value?["title"] as? String ?? "", isUrgent: value?["is_urgent"] as? Bool ?? false, price: value?["price"] as? Int ?? 0, description: value?["description"] as? String ?? "", creationDate: value?["creation_date"] as? String ?? "", imagesUrl: ImagesUrl(small: img?["small"] as? String ?? "", thumb: img?["thumb"] as? String ?? "") )
                                tab.append(newitem)
                                
                            }
                            ItemsToShow = tab
                            print(tab)
                            showloader = false
                            apiIsProcessing = false
                        } catch let error { // `let error` is optional. It is the default.
                            print(error)
                            // Handle error here
                            apiHasFail = true
                            showloader = false
                            apiIsProcessing = false
                        }
                    }
                }.resume()
            }
    
    func loadCategories() {
                guard let url = URL(string: "http://localhost:8080/categories") else {
                    print("Your API end point is Invalid")
                    return
                }
                let request = URLRequest(url: url)
                print("hello1")
        
                URLSession.shared.dataTask(with: request) { data, response, error in
                    if let data = data {
                        do {
                            let result = try JSONDecoder().decode([Categorie].self, from: data)
                            Categories = result
                            
                            for element in Categories{
                                categoriesTab.append(element.name)
                             }
                                 
                                 } catch let error as NSError {
                                 print("\(error)")
                              }
                    }
                }.resume()
            }

    
}


#Preview {
    ListingsView()
}
