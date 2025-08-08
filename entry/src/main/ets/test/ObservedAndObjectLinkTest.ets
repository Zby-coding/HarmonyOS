// 1. 使用 @Observed 装饰 class
//    这告诉ArkUI框架：请监视所有 UserProfile 实例的属性变化。
@Observed
class UserProfile {
  public name: string;
  public level: number;

  constructor(name: string, level: number) {
    this.name = name;
    this.level = level;
  }
}


@Component
struct ProfileEditor {
  // 2. 使用 @ObjectLink 装饰器
  //    - 它声明了一个名为 userProfile 的变量。
  //    - 这个变量是一个指向父组件中 UserProfile 实例的“链接”。
  //    - 它不创建新的 UserProfile 对象，而是等待父组件传入。
  @ObjectLink userProfile: UserProfile;

  build() {
    Column({ space: 10 }) {
      Text('编辑资料').fontSize(20).fontWeight(FontWeight.Bold)

      // 3. 双向绑定到输入框
      //    - TextInput的`text`属性直接绑定到 this.userProfile.name。
      //    - 当用户在输入框中打字时，this.userProfile.name 的值会立即被修改。
      //    - 这个修改会通过 @ObjectLink 自动同步回父组件的源数据。
      TextInput({ placeholder: '输入新名称', text: this.userProfile.name })
        .onChange((value: string) => {
          this.userProfile.name = value;
        })
        .height(40)
        .backgroundColor(Color.White)

      // 4. 修改其他属性
      //    - 点击按钮时，直接修改 this.userProfile.level。
      //    - 这个修改同样会自动同步回父组件。
      Button('等级 +1')
        .onClick(() => {
          this.userProfile.level++;
        })
    }
    .padding(15)
    .backgroundColor(0xF5F5F5)
    .borderRadius(12)
    .width('90%')
  }
}


@Entry
@Component
struct UserProfilePage {
  // 1. 使用 @State 创建并持有 UserProfile 实例
  //    - @State 使 profile 变量成为组件的“状态”。当 profile 变量本身被赋予一个新对象时，UI会刷新。
  //    - 更重要的是，因为 UserProfile 是 @Observed 的，所以当 profile 指向的对象的内部属性（如name, level）变化时，UI也会刷新。
  @State profile: UserProfile = new UserProfile('张三', 10);

  build() {
    Column({ space: 20 }) {
      // 显示父组件中的当前数据
      Text('个人主页').fontSize(24).fontWeight(FontWeight.Bold)
      Row({ space: 10 }) {
        Text(`用户名: ${this.profile.name}`).fontSize(18)
        Text(`等级: Lv.${this.profile.level}`).fontSize(18).fontColor(Color.Orange)
      }
      .padding(10)
      .border({ width: 1, color: Color.Gray, radius: 8 })

      Divider()

      // 2. 将数据传递给子组件
      //    - 关键点：使用 `$` 符号！
      //    - `ProfileEditor({ userProfile: this.profile })` 只是单向传递数据。
      //    - `ProfileEditor({ userProfile: $profile })` 则是创建一个从 this.profile 到子组件 @ObjectLink 变量的双向绑定。
      ProfileEditor({ userProfile: this.profile })

    }
    .width('100%')
    .padding(20)
  }
}