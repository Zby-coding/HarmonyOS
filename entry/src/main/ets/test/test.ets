let arr: number[] = [1, 2, 3, 4, 5]
// 使用 reduce 计算总和
const sum = arr.reduce((accumulator, currentValue) => {
  console.log(`累加器: ${accumulator}, 当前值: ${currentValue}`);
  return accumulator + currentValue;
}, 0); // <-- 这里的 0 是 initialValue
console.log(sum.toString())

@Entry
@Component
struct test {
  @State count: number = 0

  build() {
    Column() {
      Text(this.count.toString())
      Button('点击自增').onClick((event: ClickEvent) => {
        this.count++
      })
      Button('点击恢复').onClick((event: ClickEvent) => {
        this.count = 0
      })
    }
    .width('100%')
  }
}