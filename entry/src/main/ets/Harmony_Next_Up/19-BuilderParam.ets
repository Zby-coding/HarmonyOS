/**
 * 代码核心功能：
 *该代码展示了ArkTS中使用自定义构建器（Builder）来构建UI组件的机制。通过定义不同的构建器方法和参数，组件可以根据不同的构建器参数渲染不同的UI。
 *
 *代码逻辑走读：
 *1. 定义了一个名为`Tmp`的类，该类包含一个字符串属性`label`，用于存储标签信息。
 *2. 定义了一个名为`overBuilder`的构建器函数，它接受一个`Tmp`类型的参数`$$`，并使用该参数来设置文本标签，同时设置文本的宽度、高度和背景颜色。
 *3. 定义了一个名为`Child`的组件结构体，它包含一个字符串属性`label`，默认值为'Child'。该组件定义了两个构建器参数方法`customBuilder`和`customOverBuilderParam`，分别不接受参数和接受`Tmp`类型参数。
 *4. 在`Child`组件的`build`方法中，使用`Column`布局来组织子组件。首先调用`customBuilderParam`方法，然后调用`customOverBuilderParam`方法并传入一个`Tmp`对象，该对象的`label`属性被设置为'global Builder label'。
 *5. 定义了一个名为`Parent`的组件结构体，它包含一个字符串属性`label`，默认值为'Parent'。该组件定义了一个构建器方法`componentBuilder`，用于渲染文本组件。
 *6. 在`Parent`组件的`build`方法中，使用`Column`布局来组织子组件。首先调用`componentBuilder`方法，然后创建一个`Child`组件，并传入`componentBuilder`和`overBuilder`作为构建器参数方法。
 */
class Tmp {
  label: string = '';
}


@Builder
function overBuilder($$: Tmp) {
  Text($$.label)
    .width(400)
    .height(50)
    .backgroundColor(Color.Green)
}


@Component
struct Child {
  label: string = 'Child';

  @Builder
  customBuilder() {
  }

  // 无参数类型，指向的customBuilder也是无参数类型
  @BuilderParam customBuilderParam: () => void = this.customBuilder;
  // 有参数类型，指向的overBuilder也是有参数类型的方法
  @BuilderParam customOverBuilderParam: ($$: Tmp) => void = overBuilder;

  build() {
    Column() {
      this.customBuilderParam()
      this.customOverBuilderParam({ label: 'global Builder label' })
    }
  }
}


@Entry
@Component
struct Parent {
  label: string = 'Parent';

  @Builder
  componentBuilder() {
    Text(`${this.label}`)
  }

  build() {
    Column() {
      this.componentBuilder()
      Child({ customBuilderParam: this.componentBuilder, customOverBuilderParam: overBuilder })
    }
  }
}