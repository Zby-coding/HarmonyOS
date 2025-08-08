@Entry
@Component
struct Index {
  @State message: string = 'Hello World';

  build() {
  }
}


// 可选参数
function sayHi(params?:string){
  console.log(params||'hello');
}
sayHi()
sayHi('1')

interface Person{
  name:string
  dance:()=>void
  sing:()=>void
}
let ym :Person = {
  name: '杨幂',
  dance: () => {
    console.log('杨幂在跳舞');
  },
  sing: (): void => {
    console.log('杨幂在唱歌');
  }
}
console.log(ym.name)
ym.dance()
ym.sing()