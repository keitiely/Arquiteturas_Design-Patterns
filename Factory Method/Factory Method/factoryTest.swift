//
//  File.swift
//  Factory Method
//
//  Created by Keitiely Silva Viana on 30/10/25.
//
import Foundation


// --- 1. A Interface do "Produto" ---
// O erro 'Cannot find type 'Veiculo'' acontecia porque
// este protocolo não existia. Nós precisamos defini-lo primeiro.
protocol Veiculo {
    func dirigir() -> String
}

// --- 2. Os "Produtos Concretos" ---
// Criamos classes reais que implementam o protocolo Veiculo.
// Você não pode instanciar um protocolo (ex: Veiculo()),
// mas pode instanciar estas classes (ex: Carro()).

class Carro: Veiculo {
    func dirigir() -> String {
        return "Dirigindo um carro."
    }
}

class Moto: Veiculo {
    func dirigir() -> String {
        return "Pilotando uma moto."
    }
}

// Subclasse que implementa o protocolo Creator para criar um tipo específico de produto
// --- 3. A "Fábrica" Abstrata (Criador) ---
// Este é o seu protocolo 'Creator'. Está correto!
// Ele define o "protótipo" do método de fábrica.
protocol Creator {
    // O método de fábrica deve retornar um tipo 'Veiculo'
    func createProduct() -> Veiculo
}

// --- 4. As "Fábricas Concretas" (Criadores Concretos) ---
// Estas classes implementam o protocolo Creator.
// Cada uma decide qual "Produto Concreto" (Carro ou Moto) será criado.

// Esta fábrica cria Carros.
class ConcreteCreatorCarro: Creator {
    // Implementação do método de fábrica
    func createProduct() -> Veiculo {
        print("Fábrica de Carros: Criando um novo Carro.")
        // CORREÇÃO: Retornamos um objeto 'Carro',
        // e não 'Veiculo()'.
        return Carro()
    }
}


// Função de demonstração para evitar código executável no topo do arquivo
struct FactoryMethodCarDemo {
    static func run() {
        print("--Usando a fabrica de Carros--")
        // O 'tipo' da variável é o protocolo (Creator)
        let fabricadeCarros: Creator = ConcreteCreatorCarro()
        
        // Chamamos o método de fábrica para obter o produto
        let meuVeiculo1 = fabricadeCarros.createProduct()
        
        //usamos o produto
        print(meuVeiculo1.dirigir())
    }
}

