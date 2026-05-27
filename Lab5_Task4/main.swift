import Foundation

class ArrayWorker {
    var numbers: [Int] = []
    
    func addNumber(_ number: Int) {
        numbers.append(number)
        print("Добавлено число: \(number)")
    }
    
    func insertNumber(_ number: Int, at index: Int) {
        if index >= 0 && index <= numbers.count {
            numbers.insert(number, at: index)
            print("Вставлено число \(number) по индексу \(index)")
        } else {
            print("Ошибка: неверный индекс")
        }
    }
    
    func removeLast() {
        if !numbers.isEmpty {
            let removed = numbers.removeLast()
            print("Удалено последнее число: \(removed)")
        } else {
            print("Массив пуст")
        }
    }
    
    func remove(at index: Int) {
        if index >= 0 && index < numbers.count {
            let removed = numbers.remove(at: index)
            print("Удалено число \(removed) по индексу \(index)")
        } else {
            print("Ошибка: неверный индекс")
        }
    }
    
    func removeAll() {
        numbers.removeAll()
        print("Все элементы удалены")
    }
    
    func printArray() {
        print("Массив: \(numbers)")
        print("Количество элементов: \(numbers.count)")
    }
    
    func getCount() -> Int {
        return numbers.count
    }
}

func main() {
    let worker = ArrayWorker()
    
    worker.addNumber(10)
    worker.addNumber(20)
    worker.addNumber(30)
    worker.printArray()
    
    worker.insertNumber(25, at: 2)
    worker.printArray()
    
    worker.removeLast()
    worker.printArray()
    
    worker.remove(at: 1)
    worker.printArray()
    
    print("Количество элементов: \(worker.getCount())")
    
    worker.removeAll()
    worker.printArray()
}

main()
