//
//  ViewController.swift
//  To-doList-MVC
//
//  Created by Keitiely Silva Viana on 06/11/25.
//

import UIKit

class TodoListViewController: UIViewController {
    
    
    @IBOutlet weak var TableView: UITableView!
    
    // --- Conexão com o MODEL ---
    // O Controller cria e gerencia sua instância do Model.
    private var todoManager = TodoManager()
    
    
    override func viewDidLoad() {
        super.viewDidLoad()
        
        // O Controller se define como o "coordenador" da Tabela (View).
        // "Tabela, quem vai te dar os dados sou EU (self)."
            TableView.dataSource = self
        
        // Título da tela (View)
        self.title = "Minhas Tarefas"
    }
    
    
    // --- Ação da VIEW ---
    // (O "Cliente" chamou o "Garçom")
    @IBAction func botaoAdicionarTocado(_ sender: UIBarButtonItem) {
        
        // 1. O Controller gerencia a UI para pedir o texto
        let alert = UIAlertController(title: "Nova Tarefa",
                                      message: "Digite o título da tarefa",
                                      preferredStyle: .alert)
        
        alert.addTextField()
        
        let acaoAdicionar = UIAlertAction(title: "Adicionar", style: .default) { [weak self] _ in
            guard let self = self,
                  let textField = alert.textFields?.first,
                  let novoTitulo = textField.text else { return }
            
            // 2. O Controller manda o pedido ao MODEL
            // "Model, adicione este item!"
            self.todoManager.addItem(title: novoTitulo)
            
            // 3. O Controller ATUALIZA A VIEW
            // "Tabela, seus dados mudaram. Recarregue!"
            self.TableView.reloadData()
        }
        
        let acaoCancelar = UIAlertAction(title: "Cancelar", style: .cancel)
        
        alert.addAction(acaoAdicionar)
        alert.addAction(acaoCancelar)
        
        present(alert, animated: true)
    }
}

// --- Coordenando a Tabela (View) com dados do (Model) ---
// O Controller faz o "meio de campo"

extension TodoListViewController: UITableViewDataSource {
    
    // Pergunta 1 da Tabela (View): "Controller, quantas linhas eu tenho?"
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        
        // O Controller pergunta ao MODEL e responde para a View.
        return todoManager.items.count
    }
    
    
    // Pergunta 2 da Tabela (View): "Controller, qual célula eu mostro na linha X?"
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        
        // 1. O Controller pede uma célula reciclável para a VIEW
        //    (Lembra do ID "TodoCell" que demos no Storyboard?)
        let cell = tableView.dequeueReusableCell(withIdentifier: "TodoCell", for: indexPath)
        
        // 2. O Controller pede os dados para o MODEL
        //    "Model, me dê o item da linha ${indexPath.row}"
        let item = todoManager.items[indexPath.row]
        
        // 3. O Controller configura a VIEW com os dados do MODEL
        cell.textLabel?.text = item.nome
        
        // (Lógica de UI extra: marcar como concluído)
        if item.isCompleted {
            cell.accessoryType = .checkmark
        } else {
            cell.accessoryType = .none
        }
        
        return cell
    }
}

