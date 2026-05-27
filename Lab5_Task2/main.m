#import <Foundation/Foundation.h>

// @interface - объявление класса
@interface Student : NSObject {
    NSString *name;
    int age;
    NSString *group;
}

- (void) setStudentName:(NSString *)n andAge:(int)a andGroup:(NSString *)g;
- (void) printInfo;

@end

// @implementation - реализация класса
@implementation Student

- (void) setStudentName:(NSString *)n andAge:(int)a andGroup:(NSString *)g {
    name = n;
    age = a;
    group = g;
}

- (void) printInfo {
    NSLog(@"Student: %@, age: %d, group: %@", name, age, group);
}

@end

// program - блок main
int main(int argc, const char * argv[]) {
    @autoreleasepool {
        Student *pavel = [Student new];
        
        [pavel setStudentName:@"Pavel Vidyuk" andAge:19 andGroup:@"IKBO-10"];
        
        [pavel printInfo];
    }
    return 0;
}
