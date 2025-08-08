class stu {
  id: number
  arr: arr[]

  constructor(id: number, arr: arr[]) {
    this.id = id
    this.arr = arr
  }
}

class arr {
  val: number

  constructor(val: number) {
    this.val = val
  }
}

@Entry
@Component
struct StateTest {
  @State num: number[] = [1, 2, 3]
  @State stu: stu = new stu(1, [new arr(10), new arr(20)])

  build() {
    Column() {
      Text(this.num.toString())
        .fontColor(Color.Red)
        .fontSize(30)
      Button('点我').onClick(() => {
        this.num[0] = 4
        console.log(this.num.toString())
      })
      Divider()
      Text(this.stu.arr[0].val.toString())
      Button('点我').onClick(() => {
        this.stu.id = 2
        console.log(JSON.stringify(this.stu))
        this.stu.arr[0].val += 100
        console.log(JSON.stringify(this.stu))
      })

    }
  }
}