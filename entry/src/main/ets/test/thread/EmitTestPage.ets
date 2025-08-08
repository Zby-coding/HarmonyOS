import { emitter } from '@kit.BasicServicesKit';

interface IParam {
  msg: string
}

let event: emitter.InnerEvent = {
  eventId: 1111
}

@Entry
@Component
struct EmitTestPage {
  @State message: string = 'Hello World';

  build() {

    Column() {
      Button('点我-->emitted').width(100).onClick(() => {
        let eventData: emitter.EventData = {
          data: { msg: "来自EmitTestPage的emitter" },
        }
        emitter.emit(event, eventData)
      })
      Button('点我-->eventHub').onClick((event) => {
        let msg: IParam = { msg:'来自EmitTestPage的emitter' }
        this.getUIContext().getHostContext()?.eventHub.emit('event', msg)
      })
    }
    .height('100%')
    .width('100%')
    .padding(30)
  }
}

// let option: emitter.Options = {
//   priority: emitter.EventPriority.HIGH
// }
// let eventData: emitter.EventData = {
//   data: { msg: "来自EmitTestPage的emitter" },
// }