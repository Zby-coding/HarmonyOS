interface IPerson {
  name: string
  age: number

  sayHi(): void
}

class Person {
  name: string
  age: number

  constructor(name: string, age: number) {
    this.name = name
    this.age = age
  }

  sayHi() {
    console.log('6666666666666666');
  }
}

export default Person

let arr: number[] = [1, 2, 3, 4, 5, 6, 7, 8, 9, 10]
arr.shift()
arr.unshift(1)
console.log(arr.toString())
arr.splice(0, 3)
console.log(arr.toString())


@Entry
@Component
struct modele {
  build() {

  }
}