import Person from './16-module'

// 创建对象
let p = new Person('张三', 18)
console.log(p.name)
console.log(p.age.toString())
p.sayHi()

@Entry
@Component
struct ImportPerson {
  build() {

  }
}