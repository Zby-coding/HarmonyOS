// 任务类
class Task {
  static id: number = 1
  // 名称
  name: string = `任务${Task.id++}`
  finished: boolean = false
}

@Styles
function card() {
  .width('95%')
  .padding(20)
  .backgroundColor(Color.White)
  .borderRadius(15)
  .shadow({
    radius: 6,
    color: '#1F000000',
    offsetX: 2,
    offsetY: 4
  })
}

//任务完成样式
@Extend(Text)
function finishedTask() {
  .decoration({ type: TextDecorationType.LineThrough })
  .fontColor('#B1B2B1')
}


// 状态管理
@Entry
@Component
struct Index {
  @State totalTask: number = 0;
  @State finishedTask: number = 0;
  @State tasks: Task[] = [];

  // 处理任务变更
  handleTaskChange() {
    // 更新任务数量
    this.totalTask = this.tasks.length
    //更新已完成任务数量
    this.finishedTask = this.tasks.filter(item => item.finished).length
  }

  build() {
    Column({ space: 10 }) {
      // 任务进度卡片
      Row() {
        Text('任务进度:')
          .fontSize(30)
          .fontWeight(FontWeight.Bold)
        Stack() {
          Progress({
            value: this.finishedTask,
            total: this.totalTask,
            type: ProgressType.Ring
          })
            .width(100)
          Row() {
            Text(this.finishedTask.toString())
              .fontSize(24)
              .fontColor('#36D')
            Text(' / ' + this.totalTask.toString())
              .fontSize(24)
          }
        }
      }
      .card()
      .margin({ top: 20, bottom: 10 })
      .justifyContent(FlexAlign.SpaceEvenly)

      // 新增任务按钮
      Button('新增任务')
        .width(200)
        .onClick(() => {
          this.tasks.push(new Task())
          this.handleTaskChange()
        })
      //任务列表
      List({ space: 10 }) {
        ForEach(this.tasks, (item: Task, index: number) => {
          ListItem() {
            Row() {
              Text(item.name)
                .fontSize(20)
              Checkbox()
                .select(item.finished)
                .onChange(val => {
                  item.finished = val
                  this.handleTaskChange()
                })
            }
            .card()
            .justifyContent(FlexAlign.SpaceBetween)
          }
          .swipeAction({end:this.DeleteButton(index)})
        })
      }
      .width('100%')
      .alignListItem(ListItemAlign.Center)
      .layoutWeight(1)
    }
    .width('100%')
    .height('100%')
    .backgroundColor('#F1F2F3')
  }
  @Builder DeleteButton(index:number){
    Button(){
      Image($r('app.media.delete'))
        .width(20)
        .onClick(()=>{
          this.tasks.splice(index,1)
          this.handleTaskChange()
        })
    }
    .width(40)
    .height(40)
    .margin(5)
  }
}

