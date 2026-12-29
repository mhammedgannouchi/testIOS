//
//  Models.swift
//  TheGoodCorner
//
//  Created by Hedi Tnani on 29/12/2026.
//

struct ImagesUrl: Codable {
    let small: String
    let thumb: String
}

struct Categorie: Codable {
    let id: Int
    let name: String
}

struct Items: Codable {
    let id: Int
    let categoryId: Int
    let title: String
    let isUrgent: Bool
    let price: Int
    let description: String
    let creationDate: String
    let imagesUrl: ImagesUrl

    enum CodingKeys: String, CodingKey {
        case id
        case categoryId = "category_id"
        case title
        case isUrgent = "is_urgent"
        case price
        case description
        case creationDate = "creation_date"
        case imagesUrl = "images_url"
    }
}
