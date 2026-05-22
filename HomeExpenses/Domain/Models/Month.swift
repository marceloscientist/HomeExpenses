import Foundation

enum Month: Int, CaseIterable, Identifiable {
    case janeiro = 1
    case fevereiro
    case marco
    case abril
    case maio
    case junho
    case julho
    case agosto
    case setembro
    case outubro
    case novembro
    case dezembro
    
    var id: Int { rawValue }
    
    var title: String {
        switch self {
        case .janeiro: return "Janeiro"
        case .fevereiro: return "Fevereiro"
        case .marco: return "Março"
        case .abril: return "Abril"
        case .maio: return "Maio"
        case .junho: return "Junho"
        case .julho: return "Julho"
        case .agosto: return "Agosto"
        case .setembro: return "Setembro"
        case .outubro: return "Outubro"
        case .novembro: return "Novembro"
        case .dezembro: return "Dezembro"
        }
    }
}
