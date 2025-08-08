/**
 * grid 网格布局组件
 *    子组件必须为gridItem
 *    支持行列数自定义宽高、支持合并
 *    行和列分割的单元格所组成
 *    若设置宽高，则为自定义的值，如果没有设置宽高，则以父组件的宽高做自适应
 *
 *    设置行列数占比
 *       属性(单位:fr 行列数占比)
 *       rowTemplate 控制行数和尺寸占比
 *       columnTemplate 控制列数和尺寸占比
 *
 *    eg:计算器、wx小程序
 *
 *
 */
import font from '@ohos.font';

interface TaoBaoItemContent {
  title: string
  icon: ResourceStr
}

@Entry
@Component
struct TaoBaoPage {
  // 数据源
  contentList: TaoBaoItemContent[] = [
    { title: '每日好店', icon: $r('app.media.ic_store') },
    { title: '阿里药房', icon: $r('app.media.ic_drug') },
    { title: '粑粑农场', icon: $r('app.media.ic_farm') },
    { title: '菜鸟', icon: $r('app.media.ic_cainiao') },
    { title: '阿里拍卖', icon: $r('app.media.ic_ali') },
    { title: '每日好店', icon: $r('app.media.ic_store') },
    { title: '阿里药房', icon: $r('app.media.ic_drug') },
    { title: '粑粑农场', icon: $r('app.media.ic_farm') },
    { title: '菜鸟', icon: $r('app.media.ic_cainiao') },
    { title: '阿里拍卖', icon: $r('app.media.ic_ali') },
    { title: '每日好店', icon: $r('app.media.ic_store') },
    { title: '阿里药房', icon: $r('app.media.ic_drug') },
    { title: '粑粑农场', icon: $r('app.media.ic_farm') },
    { title: '菜鸟', icon: $r('app.media.ic_cainiao') },
    { title: '阿里拍卖', icon: $r('app.media.ic_ali') },
    { title: '每日好店', icon: $r('app.media.ic_store') },
    { title: '阿里药房', icon: $r('app.media.ic_drug') },
    { title: '粑粑农场', icon: $r('app.media.ic_farm') },
    { title: '菜鸟', icon: $r('app.media.ic_cainiao') },
    { title: '阿里拍卖', icon: $r('app.media.ic_ali') }
  ]

  build() {
    Column() {
      Column() {
        //返回区域
        this.BackBuilder()
        // 搜索区域
        this.SearchBuilder()
        // 网格区域
        this.GridBuilder()
      }
    }
    .width('100%')
    .height('100%')
    .linearGradient({
      colors:
      [
        ['#271b41', 0],
        ['#481736', 1],
      ]
    })
  }

  @Builder
  BackBuilder() {
    Row() {
      Image($r('app.media.ic_left_arrow'))
        .fillColor(Color.White)
        .width(30)
      Text('最近使用')
        .fontSize(20)
        .fontColor(Color.White)
    }
    .width('100%')
    .padding({ top: 40 })
  }

  @Builder
  SearchBuilder() {
    // 层叠组件 后面的会覆盖前面的
    Stack() {
      Text()
        .width('100%')
        .height(40)
        .backgroundColor(Color.White)
        // 设置透明度 <1是不透明
        // 若同时设置父组件和子组件的透明度，则子组件会继承父组件的透明度，并与自身的透明度属性叠加。
        // 如：父组件透明度为0.1，子组件设置透明度为0.8，则子组件实际透明度为0.1*0.8=0.08。
        .opacity(.3)
        .borderRadius(20)
      Row({ space: 10 }) {
        Image($r('app.media.ic_mirror'))
          .width(25)
          .fillColor(Color.White)
        Text('搜索')
          .fontSize(15)
          .fontColor(Color.White)
      }
      .padding({ left: 10 })
      .width('100%')
    }
    .padding(10)
  }

  @Builder
  GridBuilder() {
    Grid() {
      ForEach(this.contentList, (item: TaoBaoItemContent, index: number) => {
        this.GridItemBuilder(item)
      })
    }
    .rowsTemplate('1fr 1fr 1fr 1fr 1fr')
    .columnsTemplate('1fr 1fr 1fr 1fr 1fr')
    .width('100%')
    .height(360)
  }

  @Builder
  GridItemBuilder(item: TaoBaoItemContent) {
    GridItem() {
      Column({ space: 10 }) {
        Image(item.icon)
          .width(40)
          .borderRadius(5)
        Text(item.title)
          .fontSize(15)
          .fontColor(Color.White)
      }

    }
  }
}