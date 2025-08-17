// Swift ML Experiments Example (MLExperiments.swift)
import Foundation

struct MLExperiment {
    let data: [Double]
    func mean() -> Double {
        return data.reduce(0, +) / Double(data.count)
    }
    func std() -> Double {
        let m = mean()
        return sqrt(data.map { pow($0 - m, 2) }.reduce(0, +) / Double(data.count))
    }
    func summary() {
        print("Data: \(data)")
        print("Mean: \(mean())")
        print("Std: \(std())")
        print("Min: \(data.min() ?? 0)")
        print("Max: \(data.max() ?? 0)")
    }
}

let experiment = MLExperiment(data: (1...100).map { Double($0) })
experiment.summary()
