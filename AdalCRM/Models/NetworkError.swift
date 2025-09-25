//
//  NetworkError.swift
//  AdalCRM
//
//  Created by Ash Mels on 9/23/25.
//

import Foundation

enum NetworkError: Error {
    case invalidURL        // Некорректный адрес
    case noData            // Нет данных
    case decodingError     // Ошибка парсинга JSON
    case unauthorized      // Нет доступа (401)
    case serverError       // Ошибка сервера
    case unknown           // Любая другая ошибка
}
