import { UserModel } from '../model/UserModel';
import CreateTaskModel from './TaskModel';

@Entry
@Component
struct StatePage {
  @State message: string = 'Hello World';
  @State user: UserModel = new UserModel(1, '小王')
  @State users: UserModel[] = [new UserModel(1, '小王'), new UserModel(2, '小帅'), new UserModel(3, '小美')]
  @State users2: Array<UserModel> = [new UserModel(1, '晓棠'), new UserModel(2, '小睇')]
  private today: Date = new Date()
  username: string = '晓棠'

  // 组件加载完毕后
  aboutToAppear(): void {
    const arr = CreateTaskModel.initData()
    console.log(' -----> ', JSON.stringify(arr))
  }

  build() {
    Column() {
      Text(`${this.today.toLocaleString()}`)
        .fontSize(30)
    }
    .height('100%')
    .width('100%')
  }
}