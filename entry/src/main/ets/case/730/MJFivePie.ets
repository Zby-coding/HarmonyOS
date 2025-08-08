@Entry
@Component
struct MJFivePie {
  build() {
    RelativeContainer() {
      Text()
        .height(70)
        .width(70)
        .border({ width: 7, color: Color.White })
        .borderRadius(35)
        .alignRules({
          middle: { anchor: 'yyy', align: HorizontalAlign.Center },
          center: { anchor: 'yyy', align: VerticalAlign.Center },
        })
      Text()
        .height(40)
        .width(40)
        .border({ width: 7, color: Color.White })
        .borderRadius(20)
        .alignRules({
          middle: { anchor: 'yyy', align: HorizontalAlign.Center },
          center: { anchor: 'yyy', align: VerticalAlign.Center },
        })
      Text()
        .height(100)
        .id('yyy')
        .width(100)
        .border({ width: 7, color: Color.Green })
        .borderRadius(50)
        .alignRules({
          end: { anchor: 'cnm', align: HorizontalAlign.End },
          bottom: { anchor: 'cnm', align: VerticalAlign.Bottom }
        })
        .margin(15)
      Text()
        .height(40)
        .width(40)
        .border({ width: 7, color: Color.White })
        .borderRadius(20)
        .alignRules({
          middle: { anchor: 'zzz', align: HorizontalAlign.Center },
          center: { anchor: 'zzz', align: VerticalAlign.Center },
        })
      Text()
        .height(70)
        .width(70)
        .border({ width: 7, color: Color.White })
        .borderRadius(35)
        .alignRules({
          middle: { anchor: 'zzz', align: HorizontalAlign.Center },
          center: { anchor: 'zzz', align: VerticalAlign.Center },
        })
      Text()
        .height(100)
        .id('zzz')
        .width(100)
        .border({ width: 7, color: Color.Green })
        .borderRadius(50)
        .alignRules({
          left: { anchor: 'cnm', align: HorizontalAlign.Start },
          top: { anchor: 'cnm', align: VerticalAlign.Top }
        })
        .margin(15)
      Text()
        .height(40)
        .width(40)
        .border({ width: 7, color: Color.White })
        .borderRadius(20)
        .alignRules({
          middle: { anchor: 'mmm', align: HorizontalAlign.Center },
          center: { anchor: 'mmm', align: VerticalAlign.Center },
        })
      Text()
        .height(70)
        .width(70)
        .border({ width: 7, color: Color.White })
        .borderRadius(35)
        .alignRules({
          middle: { anchor: 'mmm', align: HorizontalAlign.Center },
          center: { anchor: 'mmm', align: VerticalAlign.Center },
        })
      Text()
        .id('mmm')
        .height(100)
        .width(100)
        .border({ width: 7, color: Color.Blue })
        .borderRadius(50)
        .alignRules({
          right: { anchor: 'cnm', align: HorizontalAlign.End },
          top: { anchor: 'cnm', align: VerticalAlign.Top }
        })
        .margin(15)

      Text()
        .height(40)
        .width(40)
        .border({ width: 7, color: Color.White })
        .borderRadius(20)
        .alignRules({
          middle: { anchor: 'ppp', align: HorizontalAlign.Center },
          center: { anchor: 'ppp', align: VerticalAlign.Center },
        })
      Text()
        .height(70)
        .width(70)
        .id('ppp')
        .border({ width: 7, color: Color.White })
        .borderRadius(35)
        .alignRules({
          middle: { anchor: 'ttt', align: HorizontalAlign.Center },
          center: { anchor: 'ttt', align: VerticalAlign.Center },
        })
      Text()
        .height(100)
        .id('ttt')
        .width(100)
        .border({ width: 7, color: Color.Blue })
        .borderRadius(50)
        .alignRules({
          left: { anchor: 'cnm', align: HorizontalAlign.Start },
          bottom: { anchor: 'cnm', align: VerticalAlign.Bottom }
        })
        .margin(15)
      Text()
        .height(40)
        .width(40)
        .border({ width: 7, color: Color.White })
        .borderRadius(20)
        .alignRules({
          middle: { anchor: '__container__', align: HorizontalAlign.Center },
          center: { anchor: '__container__', align: VerticalAlign.Center },
        })
      Text()
        .height(70)
        .width(70)
        .border({ width: 7, color: Color.White })
        .borderRadius(35)
        .alignRules({
          middle: { anchor: '__container__', align: HorizontalAlign.Center },
          center: { anchor: '__container__', align: VerticalAlign.Center },
        })
      Text()
        .height(100)
        .width(100)
        .id('xxx')
        .border({ width: 7, color: Color.Red })
        .borderRadius(50)
        .alignRules({
          middle: { anchor: '__container__', align: HorizontalAlign.Center },
          center: { anchor: '__container__', align: VerticalAlign.Center },
        })

      Text()
        .height(420)
        .width(300)
        .border({ width: 7, color: Color.Black })
        .borderRadius(25)
        .id('cnm')
        .alignRules({
          center: { anchor: '__container__', align: VerticalAlign.Center },
          middle: { anchor: '__container__', align: HorizontalAlign.Center },
        })
    }
    .backgroundColor('#F2F2F2')

  }
}