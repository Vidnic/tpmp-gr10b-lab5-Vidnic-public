import Foundation

class DictionaryManager {
    var dictionary: [String: String] = [:]
    
    func initEmpty() {
        dictionary = [:]
        print("Создан пустой словарь")
    }
    
    func initWithData() {
        dictionary = [
            "apple": "яблоко",
            "car": "машина",
            "house": "дом",
            "cat": "кошка",
            "dog": "собака"
        ]
        print("Словарь инициализирован данными")
    }
    
    func inputData() {
        print("Введите ключ:")
        let key = readLine() ?? ""
        print("Введите значение:")
        let value = readLine() ?? ""
        dictionary[key] = value
        print("Добавлено: \(key) -> \(value)")
    }
    
    func getCount() {
        print("Количество элементов в словаре: \(dictionary.count)")
    }
    
    func getValueByKey() {
        print("Введите ключ:")
        let key = readLine() ?? ""
        if let value = dictionary[key] {
            print("Ключ: \(key), Значение: \(value)")
        } else {
            print("Ключ не найден")
        }
    }
    
    func printAll() {
        if dictionary.isEmpty {
            print("Словарь пуст")
        } else {
            print("Все элементы словаря:")
            for (key, value) in dictionary {
                print("\(key) : \(value)")
            }
        }
    }
    
    func addElement() {
        print("Введите ключ:")
        let key = readLine() ?? ""
        print("Введите значение:")
        let value = readLine() ?? ""
        dictionary[key] = value
        print("Элемент добавлен")
    }
    
    func modifyElement() {
        print("Введите ключ для изменения:")
        let key = readLine() ?? ""
        if dictionary[key] != nil {
            print("Введите новое значение:")
            let newValue = readLine() ?? ""
            dictionary[key] = newValue
            print("Элемент изменен")
        } else {
            print("Ключ не найден")
        }
    }
    
    func sortByKey() {
        let sorted = dictionary.sorted { $0.key < $1.key }
        print("Сортировка по ключу:")
        for (key, value) in sorted {
            print("\(key) : \(value)")
        }
    }
    
    func sortByValue() {
        let sorted = dictionary.sorted { $0.value < $1.value }
        print("Сортировка по значению:")
        for (key, value) in sorted {
            print("\(key) : \(value)")
        }
    }
    
    func removeElement() {
        print("Введите ключ для удаления:")
        let key = readLine() ?? ""
        if dictionary.removeValue(forKey: key) != nil {
            print("Элемент удален")
        } else {
            print("Ключ не найден")
        }
    }
    
    func removeAll() {
        dictionary.removeAll()
        print("Все элементы удалены")
    }
}

func showMenu() {
    print("""
    
    === МЕНЮ ===
    1. Инициализировать пустой словарь
    2. Инициализировать словарь с данными
    3. Ввод данных в словарь
    4. Подсчитать количество элементов
    5. Вывести значение по ключу
    6. Вывести все элементы
    7. Добавить элемент
    8. Модифицировать элемент
    9. Сортировать по ключу
    10. Сортировать по значению
    11. Удалить элемент
    12. Удалить все элементы
    0. Выход
    Выберите операцию:
    """)
}

func main() {
    let manager = DictionaryManager()
    var choice = -1
    
    while choice != 0 {
        showMenu()
        let input = readLine() ?? ""
        choice = Int(input) ?? -1
        
        switch choice {
        case 1:
            manager.initEmpty()
        case 2:
            manager.initWithData()
        case 3:
            manager.inputData()
        case 4:
            manager.getCount()
        case 5:
            manager.getValueByKey()
        case 6:
            manager.printAll()
        case 7:
            manager.addElement()
        case 8:
            manager.modifyElement()
        case 9:
            manager.sortByKey()
        case 10:
            manager.sortByValue()
        case 11:
            manager.removeElement()
        case 12:
            manager.removeAll()
        case 0:
            print("До свидания")
        default:
            print("Неверный выбор")
        }
    }
}

main()
