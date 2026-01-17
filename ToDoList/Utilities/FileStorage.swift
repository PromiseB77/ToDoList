//
//  FileStorage.swift
//  ToDoList
//
//  Created by Promise Barua on 16/1/26.
//

import Foundation

enum FileStorage {
    static func documentsDirectory() -> URL {
        FileManager.default.urls(for: .documentDirectory, in: .userDomainMask)[0]
    }

    static func fileURL(fileName: String) -> URL {
        documentsDirectory().appendingPathComponent(fileName)
    }
}
