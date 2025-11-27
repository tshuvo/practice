class Person {
  final String name;
  final int age;

  Person({required this.name, required this.age});

  Person replaceObject({String? mName, int? mAge}){
    return Person(name: mName ?? this.name, age: mAge ?? this.age);
  }
}