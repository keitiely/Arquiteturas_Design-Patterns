//
//  AbstractFactory.swift
//  Factory Method
//
//  Created by Keitiely Silva Viana on 31/10/25.
//

import Foundation
// --- 1. As Interfaces dos "Produtos Abstratos" (A Família) ---
// Precisamos de contratos para cada parte da nossa família de produtos.

protocol Motor {
    func getTipo() -> String
}

protocol Roda {
    func getTamanho() -> Int
}

protocol Veiculo2 {
    func dirigir() -> String
}

// --- 2. Os "Produtos Concretos" (Implementações da Família 1: Carro) ---
class MotorDeCarro: Motor {
    func getTipo() -> String { return "V8" }
}

class RodaDeCarro: Roda {
    func getTamanho() -> Int { return 18 } // Aro 18
}

class Carro2: Veiculo2 {
    func dirigir() -> String { return "Dirigindo um carro com motor V8 e rodas aro 18." }
}

// --- 3. Os "Produtos Concretos" (Implementações da Família 2: Moto) ---
class MotorDeMoto: Motor {
    func getTipo() -> String { return "Bicilíndrico" }
}

class RodaDeMoto: Roda {
    func getTamanho() -> Int { return 17 } // Aro 17
}

class Moto2: Veiculo2 {
    func dirigir() -> String { return "Pilotando uma moto bicilíndrica com rodas aro 17." }
}


// --- 4. A "Fábrica Abstrata" (A "Super-Fábrica") ---
// Define a interface para criar TODOS os produtos da família.
// Note que ela tem VÁRIOS métodos de fábrica.
protocol FabricaDeVeiculos2 {
    func criarMotor() -> Motor
    func criarRoda() -> Roda
    func criarVeiculoPrincipal() -> Veiculo2 // Este era o nosso Factory Method original
}


// --- 5. As "Fábricas Concretas" ---
// Implementam a "Super-Fábrica" para cada família específica.

// Esta fábrica SÓ sabe criar peças de Carro.
class FabricaDeCarros2: FabricaDeVeiculos2 {
    func criarMotor() -> Motor {
        print("Fabricando motor de carro (V8)...")
        return MotorDeCarro()
    }
    
    func criarRoda() -> Roda {
        print("Fabricando roda de carro (Aro 18)...")
        return RodaDeCarro()
    }
    
    func criarVeiculoPrincipal() -> Veiculo2 {
        print("Fabricando o chassi do Carro...")
        return Carro2()
    }
}

// Esta fábrica SÓ sabe criar peças de Moto.
class FabricaDeMotos2: FabricaDeVeiculos2 {
    func criarMotor() -> Motor {
        print("Fabricando motor de moto (Bicilíndrico)...")
        return MotorDeMoto()
    }
    
    func criarRoda() -> Roda {
        print("Fabricando roda de moto (Aro 17)...")
        return RodaDeMoto()
    }
    
    func criarVeiculoPrincipal() -> Veiculo2  {
        print("Fabricando o quadro da Moto...")
        return Moto2()
    }
}


// --- 6. Exemplo de Uso (Código Cliente) ---

// O cliente (nosso código principal) quer montar um veículo,
// mas não quer saber os detalhes de 'MotorDeCarro' ou 'RodaDeMoto'.
// Ele só precisa de uma fábrica.

class ClienteMontadora {
    private let fabrica: FabricaDeVeiculos2
    
    // O cliente recebe a fábrica abstrata.
    // Ele não sabe (nem se importa) se é uma fábrica de carros ou motos.
    init(fabrica: FabricaDeVeiculos2) {
        self.fabrica = fabrica
    }
    
    func montarEUsarVeiculo() {
        print("Cliente: Vou montar um veículo com a fábrica que recebi.")
        
        // Ele pede as peças para a fábrica.
        // A fábrica garante que todas as peças são compatíveis.
        let motor = fabrica.criarMotor()
        let roda = fabrica.criarRoda()
        let veiculo = fabrica.criarVeiculoPrincipal()
        
        print("Cliente: Peças recebidas!")
        print("-> Motor: \(motor.getTipo())")
        print("-> Roda: \(roda.getTamanho()) polegadas")
        
        // Usa o produto final
        print(veiculo.dirigir())
    }
}

// --- Vamos montar um CARRO ---
//print("--- Iniciando com a Fábrica de CARROS ---")
//let fabricaDeCarros: FabricaDeVeiculos2 = FabricaDeCarros2()
//let cliente1 = ClienteMontadora(fabrica: fabricaDeCarros)
//cliente1.montarEUsarVeiculo()
//
//
//// --- Vamos montar uma MOTO ---
//print("\n--- Trocando para a Fábrica de MOTOS ---")
//let fabricaDeMotos: FabricaDeVeiculos2 = FabricaDeMotos2()
//let cliente2 = ClienteMontadora(fabrica: fabricaDeMotos)
//// Note que o código do cliente é EXATAMENTE O MESMO!
//cliente2.montarEUsarVeiculo()
