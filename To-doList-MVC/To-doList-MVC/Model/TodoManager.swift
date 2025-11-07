//
//  TodoManager.swift
//  To-doList-MVC
//
//  Created by Keitiely Silva Viana on 06/11/25.
//

import Foundation

class TodoManager {
    // O Model guarda o "estado" da aplicação.
    // 'private(set)' significa que só o Manager pode MUDAR a lista,
    // mas outros podem LER.
    private(set) var items: [TodoItem] = []
    
    // A "lógica de negócio" (Regras)
    
 func addItem(title: String) {
        // Regra: Não adicionar itens vazios
        if title.isEmpty {
            return
        }
     let newItem = TodoItem(nome: title)
        items.append(newItem)
    }
    
  func completeItem(at index: Int) {
        if items.indices.contains(index) {
            items[index].isCompleted = true
        }
    }
}

