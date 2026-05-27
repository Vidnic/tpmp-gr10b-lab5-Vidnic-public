#import <Foundation/Foundation.h>

// @interface - объявление класса
@interface ArrayManager : NSObject {
    NSMutableArray *mutableArray;
    NSArray *immutableArray;
}

- (void) createEmptyMutableArray;
- (void) addElement:(id)element;
- (void) insertElement:(id)element atIndex:(int)index;
- (void) removeLastElement;
- (void) removeElementAtIndex:(int)index;
- (void) removeAllElements;
- (void) printMutableArray;
- (int) getMutableArrayCount;
- (void) createImmutableArrayFromInput;
- (void) printImmutableArray;
- (int) getImmutableArrayCount;

@end

// @implementation - реализация класса
@implementation ArrayManager

- (void) createEmptyMutableArray {
    mutableArray = [[NSMutableArray alloc] init];
    NSLog(@"Создан пустой изменяемый массив");
}

- (void) addElement:(id)element {
    [mutableArray addObject:element];
    NSLog(@"Добавлен элемент: %@", element);
}

- (void) insertElement:(id)element atIndex:(int)index {
    if (index <= [mutableArray count]) {
        [mutableArray insertObject:element atIndex:index];
        NSLog(@"Вставлен элемент %@ по индексу %d", element, index);
    } else {
        NSLog(@"Ошибка: индекс %d превышает размер массива", index);
    }
}

- (void) removeLastElement {
    if ([mutableArray count] > 0) {
        [mutableArray removeLastObject];
        NSLog(@"Удален последний элемент");
    } else {
        NSLog(@"Массив пуст, нельзя удалить элемент");
    }
}

- (void) removeElementAtIndex:(int)index {
    if (index < [mutableArray count]) {
        [mutableArray removeObjectAtIndex:index];
        NSLog(@"Удален элемент по индексу %d", index);
    } else {
        NSLog(@"Ошибка: индекс %d выходит за пределы массива", index);
    }
}

- (void) removeAllElements {
    [mutableArray removeAllObjects];
    NSLog(@"Удалены все элементы массива");
}

- (void) printMutableArray {
    NSLog(@"Изменяемый массив: %@", mutableArray);
    NSLog(@"Количество элементов: %lu", (unsigned long)[mutableArray count]);
}

- (int) getMutableArrayCount {
    return (int)[mutableArray count];
}

- (void) createImmutableArrayFromInput {
    NSLog(@"Введите элементы через пробел и нажмите Enter:");
    char input[255];
    fgets(input, 255, stdin);
    NSString *inputString = [NSString stringWithUTF8String:input];
    NSArray *tempArray = [inputString componentsSeparatedByCharactersInSet:[NSCharacterSet whitespaceAndNewlineCharacterSet]];
    NSMutableArray *filteredArray = [NSMutableArray array];
    for (NSString *item in tempArray) {
        if ([item length] > 0) {
            [filteredArray addObject:item];
        }
    }
    immutableArray = [NSArray arrayWithArray:filteredArray];
    NSLog(@"Создан неизменяемый массив");
}

- (void) printImmutableArray {
    NSLog(@"Неизменяемый массив: %@", immutableArray);
    NSLog(@"Количество элементов: %lu", (unsigned long)[immutableArray count]);
}

- (int) getImmutableArrayCount {
    return (int)[immutableArray count];
}

@end

// program - блок main
int main(int argc, const char * argv[]) {
    @autoreleasepool {
        ArrayManager *manager = [[ArrayManager alloc] init];
        
        // Работа с изменяемым массивом
        [manager createEmptyMutableArray];
        [manager addElement:@"Первый"];
        [manager addElement:@"Второй"];
        [manager addElement:@"Третий"];
        [manager printMutableArray];
        
        [manager insertElement:@"Вставленный" atIndex:1];
        [manager printMutableArray];
        
        [manager removeLastElement];
        [manager printMutableArray];
        
        [manager removeElementAtIndex:1];
        [manager printMutableArray];
        
        NSLog(@"Количество элементов в изменяемом массиве: %d", [manager getMutableArrayCount]);
        
        [manager removeAllElements];
        [manager printMutableArray];
        
        // Работа с неизменяемым массивом
        [manager createImmutableArrayFromInput];
        [manager printImmutableArray];
        NSLog(@"Количество элементов в неизменяемом массиве: %d", [manager getImmutableArrayCount]);
    }
    return 0;
}
