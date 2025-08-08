import { CartGood, goodList } from '../..//data/GoodData'

const MAIN_RED: string = '#f4304b'

const LIGHT_GRAY: string = '#f5f5f5'

const DEEP_GRAY: string = '#bebebe'

@Entry
@Component
export default struct Main {
  @State
  totalCount: number = 0
  @State
  list: CartGood[] = goodList
  @State
  count: number = 0
  @State
  totalPrice: number = 0
  @State
  ids: number[] = []
  @State
  isAllSelected: boolean = false // 是否全选
  @State
  selectedCount: number = 0 // 选中的商品种类数

  aboutToAppear() {
    // 初始化时计算一次
    this.calculateTotal()
  }

  // 计算选中商品的总价和总数量
  calculateTotal() {
    let price = 0
    let count = 0
    let selectedCount = 0

    this.list.forEach(item => {
      if (item.isChecked) {
        selectedCount++
        count += item.count
        price += item.good.jdPrice * item.count
      }
    })

    this.selectedCount = selectedCount
    this.totalCount = count
    this.totalPrice = price
    this.isAllSelected = selectedCount > 0 && selectedCount === this.list.length
  }

  // 1. 在父组件中，添加一个真正执行删除操作的方法
  handleDeleteItem(index: number) {
    console.log(`[Main] 接到删除通知，正在删除索引: ${index}`);
    // 直接操作 @State 装饰的数组，ArkUI会检测到变化并刷新UI
    this.list.splice(index, 1);
    this.calculateTotal() // 删除后重新计算
    this.calculateTotal() // 数量变化后重新计算
  }

  // 添加处理增加数量的方法
  handleIncreaseItem(index: number) {
    console.log(`[Main] 增加索引 ${index} 的商品数量`);
    // 修改数量
    this.list[index].count++;
    // 关键：强制触发 @State 数组的更新
    this.list = [...this.list];
    this.calculateTotal() // 数量变化后重新计算
  }

  // 添加处理减少数量的方法
  handleDecreaseItem(index: number) {
    console.log(`[Main] 减少索引 ${index} 的商品数量`);
    if (this.list[index].count > 1) { // 防止数量减到0或负数
      this.list[index].count--;
      // 关键：强制触发 @State 数组的更新
      this.list = [...this.list];
    }
  }

  // 处理单个商品的选中状态变化
  handleCheckChange(index: number, isChecked: boolean) {
    console.log(`[Main] 商品 ${index} 选中状态变为: ${isChecked}`)
    this.list[index].isChecked = isChecked
    this.list = [...this.list]
    this.calculateTotal()
  }

  // 处理全选/取消全选
  handleSelectAll(isChecked: boolean) {
    console.log(`[Main] 全选状态变为: ${isChecked}`)
    this.list.forEach(item => {
      item.isChecked = isChecked
    })
    this.list = [...this.list]
    this.calculateTotal()
  }

  build() {
    Column() {
      // 标题
      TitleCom({ len: this.list.length })
      // 内容
      ContentCom({
        list: this.list,
        onDeleteItem: this.handleDeleteItem.bind(this),
        onIncreaseItem: this.handleIncreaseItem.bind(this),
        onDecreaseItem: this.handleDecreaseItem.bind(this),
        onCheckChange: this.handleCheckChange.bind(this),
        totalPrice: this.totalPrice, // 传递总价
      })
      // 支付
      PayCom({
        totalCount: this.totalCount,
        totalPrice: this.totalPrice,
        isAllSelected: this.isAllSelected,
        onSelectAll: this.handleSelectAll.bind(this)
      })
    }
    .height('100%')
    .backgroundColor(LIGHT_GRAY)
  }
}

// 内容区域
@Component
struct ContentCom {
  @Prop
  list: CartGood[]
  // 1. 添加一个回调函数属性
  onDeleteItem?: (index: number) => void
  // 添加两个新的回调属性
  onIncreaseItem?: (index: number) => void
  onDecreaseItem?: (index: number) => void
  onCheckChange?: (index: number, isChecked: boolean) => void // 新增
  @Prop totalPrice: number = 0 // 接收总价

  @Builder
  DeleteButton(index: number) {
    Row() {
      Button('删除')
        .type(ButtonType.ROUNDED_RECTANGLE)
        .width(60)
        .height('100%')
        .borderRadius(15)
        .backgroundColor(MAIN_RED)
        .fontColor(Color.White)
        .fontSize(13)
        .onClick(() => {
          if (this.onDeleteItem) {
            this.onDeleteItem(index)
          }
        })
    }
    .padding(10)
    .justifyContent(FlexAlign.Center)
  }

  build() {
    Scroll() {
      Column() {
        // 运费 - 传递总价
        FreightCom({ totalPrice: this.totalPrice })
          .margin(10)
        // 商品列表
        Column({ space: 10 }) {
          ListTitleCom()
          List() {
            ForEach(this.list, (item: CartGood, index: number) => {
              ListItem() {
                GoodsListItem({
                  item: item,
                  onIncrease: () => {
                    if (this.onIncreaseItem) {
                      this.onIncreaseItem(index)
                    }
                  },
                  onDecrease: () => {
                    if (this.onDecreaseItem) {
                      this.onDecreaseItem(index)
                    }
                  },
                  onCheckChange: (isChecked: boolean) => {
                    if (this.onCheckChange) {
                      this.onCheckChange(index, isChecked)
                    }
                  }
                })
              }
              .swipeAction({ end: this.DeleteButton(index) })
            })
          }
          .divider({
            strokeWidth: .5,
            startMargin: 10,
            endMargin: 10,
            color: DEEP_GRAY
          })
        }
        .backgroundColor(Color.White)
        .margin({ left: 10, right: 10 })

        // 空车 商品为空时显示
        if (this.list.length == 0) {
          EmptyCom()
        }
      }
    }
    .align(Alignment.Top)
    .padding({ bottom: 10 })
    .edgeEffect(EdgeEffect.Spring)
    .layoutWeight(1)
  }
}

// 标题(显示商品种类)
@Component
struct TitleCom {
  @Prop
  len: number

  build() {
    Row() {
      // 文字
      Stack({ alignContent: Alignment.Bottom }) {
        Text(`购物车(${this.len})`)
          .height('100%')
        Text('')
          .width(25)
          .height(2)
          .linearGradient({ angle: 90, colors: [[MAIN_RED, 0], [Color.White, 1]] })
      }
      .height('100%')

      // 地址
      Row() {
        Image($r('app.media.ic_yhd_location'))
          .width(15)
          .fillColor(DEEP_GRAY)
        Text('北京市昌平区建材城西路')
          .fontSize(12)
          .fontColor(DEEP_GRAY)
      }
      .height(20)
      .padding({ left: 5, right: 5 })
      .borderRadius(10)
      .backgroundColor(LIGHT_GRAY)

      // 编辑
      Text('编辑')
    }
    .padding({ left: 20, right: 20 })
    .width('100%')
    .height(40)
    .justifyContent(FlexAlign.SpaceBetween)
    .backgroundColor(Color.White)
  }
}

// 运费（地址下方）
@Component
struct FreightCom {
  // 免运费门槛
  minPrice: number = 69.00
  // 接收总价
  @Prop totalPrice: number = 0

  build() {
    Column() {
      // 根据总价动态显示不同内容
      if (this.totalPrice < this.minPrice) {
        // 运费不够 提示
        Row() {
          Row({ space: 5 }) {
            // 凑单免运费
            Text() {
              Span('凑单')
              Span('免运费')
                .fontColor(MAIN_RED)
            }
            .fontSize(13)
            .fontWeight(FontWeight.Medium)

            // 分割线
            Divider()
              .vertical(true)
              .height(8)
              .color(DEEP_GRAY)
              .strokeWidth(1)

            // 运费信息
            Row() {
              Text() {
                Span('还需凑单 ')
                Span(`¥${(this.minPrice - this.totalPrice).toFixed(2)}`)
                  .fontColor(MAIN_RED)
                  .fontWeight(FontWeight.Bold)
                Span(' 可免运费')
              }
              .fontSize(13)

              Image($r('app.media.ic_yhd_order_info'))
                .width(15)
            }
          }

          // 按钮
          Button() {
            Row() {
              Text('去凑单')
                .fontColor(Color.White)
                .fontSize(12)
              Image($r('app.media.ic_public_arrow_right'))
                .height(14)
                .width(10)
                .fillColor(Color.White)
            }
          }
          .backgroundColor(MAIN_RED)
          .borderRadius(20)
          .padding({
            left: 10,
            top: 3,
            bottom: 3,
            right: 2
          })
        }
        .width('100%')
        .justifyContent(FlexAlign.SpaceBetween)
      } else {
        // 运费足够 提示
        Row({ space: 5 }) {
          Text('运费')
            .backgroundColor(MAIN_RED)
            .fontSize(12)
            .fontColor(Color.White)
            .padding(2)
            .borderRadius(3)

          Divider()
            .vertical(true)
            .height(12)
            .strokeWidth(2)
            .color(DEEP_GRAY)

          Text('已免运费')
            .fontSize(12)
            .fontColor(Color.Gray)

          Image($r('app.media.ic_yhd_order_info'))
            .width(15)
        }
        .justifyContent(FlexAlign.Center)
      }
    }
    .borderRadius(5)
    .height(30)
    .padding({ left: 8, right: 8 })
    .linearGradient({
      angle: 180,
      colors: [['#ffe8ea', 0], [Color.White, 1]]
    })
    .width('100%')
    .justifyContent(FlexAlign.Center)
  }
}

// 支付（最下方组件）
@Component
struct PayCom {
  @Prop totalCount: number
  @Prop totalPrice: number
  @Prop isAllSelected: boolean
  onSelectAll?: (isChecked: boolean) => void

  build() {
    Row() {
      Row() {
        Checkbox({
          name: 'selectAll',
          group: 'selectAll'  // 使用不同的group避免冲突
        })
          .select(this.isAllSelected)
          .onChange((isChecked: boolean) => {
            if (this.onSelectAll) {
              this.onSelectAll(isChecked)
            }
          })
          .selectedColor(MAIN_RED)

        Text('全选')
          .fontSize(12)
      }

      Row() {
        Text('合计:')
          .fontSize(14)
        PriceCom({
          fontColor: Color.Black,
          price: this.totalPrice  // 显示实际总价
        })
        Button(`入会结算(${this.totalCount})`)  // 显示选中商品总数量
          .fontColor('#ffe3cc')
          .backgroundColor(Color.Black)
          .fontSize(14)
          .margin({ left: 5 })
          .enabled(this.totalCount > 0) // 没有选中商品时禁用按钮
      }
    }
    .justifyContent(FlexAlign.SpaceBetween)
    .padding({ left: 10, right: 10 })
    .height(48)
    .width('100%')
    .backgroundColor(Color.White)
  }
}

// 价格（根据传入的价格渲染数字）
@Component
struct PriceCom {
  @Prop price: number = 0
  fontColor: ResourceColor = MAIN_RED
  discard: boolean = false

  getSplicePrice() {
    return this.price.toFixed(2)
      .split('.')
  }

  build() {
    Text() {
      Span('¥')
        .fontSize(12)
      Span(this.getSplicePrice()[0]
        .toString())
        .fontSize(this.discard ? 12 : 16)
        .fontWeight(600)
      Span('.')
      Span(this.getSplicePrice()[1] == undefined ? '00' : this.getSplicePrice()[1])
        .fontSize(12)
    }
    .fontColor(this.fontColor)
    .decoration({ type: this.discard ? TextDecorationType.LineThrough : TextDecorationType.None })
  }
}

// 空车：购物车为空显示
@Component
struct EmptyCom {
  build() {
    Column({ space: 20 }) {
      Image($r('app.media.ic_yhd_cart_empty'))
        .width(90)
      Text('购物车竟然是空的~')
        .fontSize(14)
        .fontColor(Color.Gray)
    }
    .width('100%')
    .backgroundColor(Color.White)
    .padding(50)

  }
}

// 列表区域标题：装饰用
@Component
struct ListTitleCom {
  build() {
    Row({ space: 5 }) {
      Image($r('app.media.ic_yhd_logo'))
        .width(12)
      Text('自营')
        .fontWeight(600)
        .fontSize(15)
      Divider()
        .vertical(true)
        .height(10)
        .strokeWidth(2)
      Text('1号会员店提供服务')
        .fontColor(DEEP_GRAY)
        .fontSize(12)
    }
    .alignSelf(ItemAlign.Start)
    .padding({ left: 15, top: 10 })
  }
}

// 列表项：
@Component
struct GoodsListItem {
  @Prop item: CartGood
  onIncrease?: () => void
  onDecrease?: () => void
  onCheckChange?: (isChecked: boolean) => void // 新增

  build() {
    Row({ space: 10 }) {
      // 左 - 修改 Checkbox 以响应选中状态
      Checkbox({
        name: this.item.id, // 使用商品ID作为唯一标识
        group: 'cart'
      })
        .select(this.item.isChecked)  // 绑定选中状态
        .onChange((isChecked: boolean) => {
          if (this.onCheckChange) {
            this.onCheckChange(isChecked)
          }
        })
        .shape(CheckBoxShape.CIRCLE)
        .selectedColor(MAIN_RED)


      // 右
      Row({ space: 8 }) {
        // 商品图片
        Image(this.item.good.imageurl)
          .width(90)
          .padding(5)
          .border({ width: .5, color: DEEP_GRAY })
          .borderRadius(10)
        //   信息
        Column() {
          // 标题
          Text(this.item.good.wname)
            .maxLines(2)
            .textOverflow({ overflow: TextOverflow.Ellipsis })
            .fontSize(14)
            .fontWeight(400)
            .width('100%')
          // 价格 + 数量
          Row() {
            Column() {
              // 左
              Row() {
                Image($r('app.media.ic_yhd_hyj'))
                  .width(35)
                PriceCom({ price: this.item.good.jdPrice })
              }

              PriceCom({ discard: true, fontColor: DEEP_GRAY, price: this.item.good.jdMainPrice })
            }
            .alignItems(HorizontalAlign.Start)

            Blank()

            // 个数 Counter 内置组件
            Counter() {
              Text(this.item.count.toString())
            }
            .onInc(() => {
              console.log(`[GoodsListItem] 增加按钮被点击，当前数量: ${this.item.count}`);
              if (this.onIncrease) {
                this.onIncrease()
              }
            })
            .onDec(() => {
              console.log(`[GoodsListItem] 减少按钮被点击，当前数量: ${this.item.count}`);
              if (this.onDecrease) {
                this.onDecrease()
              }
            })
            .enableInc(true)
            // 关键：当数量为 1 时，禁用减少按钮
            .enableDec(this.item.count > 1)
            .scale({ x: .8, y: .8 })
          }
          .justifyContent(FlexAlign.SpaceBetween)
          .width('100%')
        }
        .height(90)
        .justifyContent(FlexAlign.SpaceBetween)
        .layoutWeight(1)
      }
      .layoutWeight(1)
    }
    .padding({ left: 10, top: 10, bottom: 10 })

  }
}