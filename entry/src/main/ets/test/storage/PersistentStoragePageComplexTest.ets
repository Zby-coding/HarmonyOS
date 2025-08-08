interface FoodInfo {
  name: string
  price: number
}

PersistentStorage.persistProp<FoodInfo[]>('foods', [
  { name: '酸辣土豆丝', price: 20 },
  { name: '辣椒炒肉', price: 18 },
  { name: '剁椒鱼头', price: 35 }]
)

@Entry
@Component
struct PersistentStoragePageComplexTest {
  @StorageLink('foods') foods: FoodInfo[] = []

  build() {
    Column() {
      Text(JSON.stringify(this.foods))
        .fontSize(30)
        .fontWeight(700)
        .fontColor(Color.Blue)
        .onClick(() => {
          this.foods[0] = { name: '酸辣鸡杂', price: 25 }
        })
    }
    .height('100%')
    .width('100%')
    .justifyContent(FlexAlign.Center)
    .alignItems(HorizontalAlign.Center)
  }
}