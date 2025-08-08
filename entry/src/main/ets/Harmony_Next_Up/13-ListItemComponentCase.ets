interface ContactContent {
  initial: string,
  nameList: string[]
}

@Entry
@Component
  /**
   * List组件
   * 列表包含一系列相同宽度的列表项。适合连续、多行呈现同类数据，例如图片和文本。
   *
   * 支持ListItem、ListItemGroup子组件，支持渲染控制类型
   * （if/else、ForEach、LazyForEach和Repeat）。
   *
   * 列表滚动
   *    如果列表很长，需要快速滚动到列表底部或返回列表顶部，就可以使用代码来控制滚动
   *
   * 关键步骤：
   *    1.创建控制器(ListScroller)对象
   *    2.设置给 List 组件
   *    3.调用控制器对象的方法，实现滚动
   *
   * 事件:
   * List 组件提供了很多事件供咱们使用，目前掌握一个即可onScrollIndex，其他的事件后续结合业务逻辑再进行补充
   *
   * onScrollIndex(event: (start: number, end: number, center10+: number) => void)
   * 有子组件划入或划出List显示区域时触发。从API version 10开始，List显示区域中间位置子组件变化时也会触发。
   * 计算索引值时，ListItemGroup作为一个整体占一个索引值，不计算ListItemGroup内部ListItem的索引值。
   *  - start: List显示区域内第一个子组件的索引值。
   *  - end: List显示区域内最后一个子组件的索引值。
   *  - center: List显示区域内中间位置子组件的索引值。
   * 属性:
   *    divider(value: ListDividerOptions | null)
   *    设置ListItem分割线样式，默认无分割线。
   *    List的分割线画在主轴方向两个子组件之间，第一个子组件上方和最后一个子组件下方不会绘制分割线。
   *    多列模式下，ListItem与ListItem之间的分割线起始边距从每一列的交叉轴方向起始边开始计算，
   *    单列模式从List交叉轴方向起始边开始计算。
   *
   *    sticky
   *    List(){
   *        .sticky(StickyStyle.None) // 不吸附 默认值
   *        .sticky(StickyStyle.Header) // 头部吸附
   *        .sticky(StickyStyle. Footer) //  底部吸附，如果有的话
   *    }
   *
   *
   *    配合ListItemGroup组件使用，设置ListItemGroup中header和footer是否要吸顶或吸底。
   *
   *    AlphabetIndexer组件
   *    用于快速索引列表，支持快速定位到列表中某个字母开头的列表项，属于功能组件。
   *
   *    参数名               参数类型              必填            参数描述
   *    arrayValue          Array<string>       是              字母索引字符串数组，不可设置为空。
   *     selected            number             是              初始选中项索引值，若超出索引值范围，则取默认值0。
   *                                                           从API version 10开始，该参数支持$$双向绑定变量。
   *                                                            ListItem设置多态样式时，被按压的子组件上下的分割线不绘制。
   *
   *
   *
   *
   */
struct ListItemComponent {
  contacts: ContactContent[] = [
    { initial: 'A', nameList: ['阿猫', '阿狗', '阿虎', '阿龙', '阿鹰', '阿狼', '阿豹', '阿狮', '阿象', '阿鲸'] },
    { initial: 'B', nameList: ['白兔', '白鸽', '白鹤', '白鹭', '白狐', '白狼', '白虎', '白鹿', '白蛇', '白马'] },
    { initial: 'C', nameList: ['春花', '春风', '春雨', '春草', '春柳', '春燕', '春莺', '春蝶', '春蓝', '春绿'] },
    { initial: 'D', nameList: ['冬雪', '冬梅', '冬松', '冬竹', '冬云', '冬霜', '冬月', '冬夜', '冬青', '冬红'] },
    { initial: 'E', nameList: ['饿狼', '饿虎', '饿鹰', '饿豹', '饿熊', '饿蛇', '饿鱼', '饿虾', '饿蟹', '饿蚌'] },
    { initial: 'F', nameList: ['飞鸟', '飞鱼', '飞虫', '飞蜂', '飞蝶', '飞蛾', '飞蝉', '飞蝗', '飞鼠', '飞猫'] },
    { initial: 'G', nameList: ['孤狼', '孤鹰', '孤虎', '孤豹', '孤蛇', '孤鲨', '孤鲸', '孤鹿', '孤雁', '孤鸿'] },
    { initial: 'H', nameList: ['海鸥', '海龟', '海豚', '海星', '海马', '海葵', '海参', '海胆', '海螺', '海贝'] },
    { initial: 'I', nameList: ['火焰', '火球', '火箭', '火山', '火车', '火柴', '火把', '火鸟'] },
    { initial: 'J', nameList: ['金鱼', '金狮', '金刚', '金鹿', '金蛇', '金鹰', '金豹', '金虎', '金狐', '金猫'] },
    { initial: 'K', nameList: ['孔雀', '恐龙', '开心', '开怀', '开朗', '开拓', '开口', '开花', '开眼', '开天'] },
    { initial: 'L', nameList: ['老虎', '老鹰', '老鼠', '老狼', '老狗', '老猫', '老熊', '老鹿', '老龟', '老蛇'] },
    { initial: 'M', nameList: ['玫瑰', '牡丹', '梅花', '茉莉', '木兰', '棉花', '蜜蜂', '蚂蚁', '马蜂', '蟒蛇'] },
    { initial: 'N', nameList: ['南山', '南极', '南海', '南京', '南阳', '南风', '南瓜', '南竹', '南花', '南鸟'] },
    {
      initial: 'O',
      nameList: ['熊猫', '欧鹭', '欧洲', '欧阳', '欧文', '欧若拉', '欧米茄', '欧罗巴', '欧菲莉亚', '欧瑞斯']
    },
    { initial: 'P', nameList: ['苹果', '葡萄', '琵琶', '枇杷', '菩提', '瓢虫', '瓢泼', '飘零', '飘渺', '飘飘然'] },
    { initial: 'Q', nameList: ['七喜', '强风', '奇迹', '乾坤', '奇才', '晴天', '青竹', '秋水', '轻舞', '清泉'] },
    { initial: 'R', nameList: ['瑞雪', '瑞兽', '瑞光', '瑞云', '瑞彩', '瑞气', '瑞香', '瑞草', '瑞莲', '瑞竹'] },
    { initial: 'S', nameList: ['三羊', '三狗', '三猫', '三鱼', '三角', '三鹿', '三鹰', '三蛇', '三狐', '三豹'] },
    { initial: 'T', nameList: ['太阳', '天空', '田园', '太极', '太湖', '天鹅', '太空', '天使', '坦克', '甜橙'] },
    { initial: 'U', nameList: ['乌鸦', '乌鹊', '乌鱼', '乌龟', '乌云', '乌梅', '乌木', '乌金', '乌黑', '乌青'] },
    { initial: 'V', nameList: ['五虎', '五狼', '五鹰', '五豹', '五熊', '五蛇', '五鲨', '五鲸', '五鹿', '五马'] },
    { initial: 'W', nameList: ['悟空', '微笑', '温暖', '无畏', '温柔', '舞蹈', '问心', '悟道', '未来', '文学'] },
    { initial: 'X', nameList: ['西风', '西洋', '西子', '西施', '西岳', '西湖', '西柚', '西竹', '西花', '西鸟'] },
    { initial: 'Y', nameList: ['夜猫', '夜鹰', '夜莺', '夜空', '夜色', '夜月', '夜影', '夜翼', '夜狐', '夜狼'] },
    { initial: 'Z', nameList: ['珍珠', '紫薇', '紫霞', '紫竹', '紫云', '紫燕', '紫鸢', '紫藤', '紫荆', '紫罗兰'] },
  ]
  // 控制器
  listScroller: ListScroller = new ListScroller()
  // 字母表
  @State selIndex: number = 0
  alphabets: string[] = ['A', 'B', 'C', 'D', 'E', 'F', 'G', 'H', 'I', 'J', 'K',
    'L', 'M', 'N', 'O', 'P', 'Q', 'R', 'S', 'T', 'U', 'V', 'W', 'X', 'Y', 'Z']

  getRandomColor(): ResourceColor {
    const r = Math.floor(Math.random() * 256);
    const g = Math.floor(Math.random() * 256);
    const b = Math.floor(Math.random() * 256);
    return `rgba(${r}, ${g}, ${b}, 0.5)`;
  }

  @Builder
  headBuilder() {
    Column() {
      Row() {
        Text('通讯录')
          .fontSize(20)
          .width('95%')
          .height(50)
          .fontColor('#36d')
          .width('100%')
          .textAlign(TextAlign.Center)
      }

      Row() {
        TextInput({ placeholder: '搜索' })
          .fontColor(Color.Gray)
          .backgroundColor('#FFFFFF')
          .fontSize(15)
          .textAlign(TextAlign.Center)
      }
    }
    .width('100%')
    .height(100)
  }

  @Builder
  itemBuilder(text: string) {
    Text(text)
      .margin(10)
      .fontSize(20)
      .fontWeight(700)
      .width('95%')
      .height(40)
      .backgroundColor('#ccc')
  }

  @Builder
  contactBuilder(name: string, contact: ResourceStr, color: ResourceColor) {
    ListItem() {
      Row({ space: 10 }) {
        Image(contact)
          .width(40)
          .height(40)
          .fillColor(color)
          .margin(10)
        Text(name)
          .fontSize(20)
          .margin({ left: 10 })
      }
    }
  }

  build() {
    Stack() {
      // 1. 主内容：头部 + 列表
      Column() {
        this.headBuilder()

        List({ space: 5, scroller: this.listScroller }) {
          ForEach(this.contacts, (item: ContactContent) => {
            ListItemGroup({ header: this.itemBuilder(item.initial), space: 15 }) {
              ForEach(item.nameList, (name: string) => {
                this.contactBuilder(name, $r('app.media.ic_contact'), this.getRandomColor())
              })
            }
          })
        }
        .divider({
          strokeWidth: 1,
          color: '#ccc',
          startMargin: 50,
          endMargin: 10
        })
        .onScrollIndex((start: number) => {
          this.selIndex = start
        })
        .sticky(StickyStyle.Header)
        .layoutWeight(1)
      }
      .width('100%')
      .height('100%')

      // 2. ✅ 字母索引器：放在 Stack 顶层，悬浮右侧
      AlphabetIndexer({ arrayValue: this.alphabets, selected: $$this.selIndex })
        .align(Alignment.End)
        .usingPopup(true)
        .popupColor(Color.Orange)
        .popupBackground(Color.Pink)
        .offset({ x: 160 })
        .onSelect((index: number) => {
          console.log('AlphabetIndexer selected:', index)
          this.listScroller.scrollToIndex(index)
        })
    }
    .width('100%')
    .height('100%')
    .backgroundColor('#F2F4F5')
  }
}