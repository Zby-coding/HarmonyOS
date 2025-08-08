/**
 * @BuilderParam用于定制化组件
 * @BuilderParam装饰的方法只能被自定义构建函数（@Builder装饰的方法）初始化。
 *
 * 展示了如何在ArkTS中使用自定义构建器（Builder）机制来实现组件的构建过程。
 * 具体来说，Parent组件通过传递一个自定义构建器componentBuilder给Child
 * 组件，使得Child组件在其构建过程中可以调用并执行这个构建器。
 *
 * 使用@BuilderParam装饰的变量只能通过@Builder函数进行初始化。
 * 当@Require装饰器和@BuilderParam装饰器一起使用时，@BuilderParam装饰器必须进行初始化。
 * @BuilderParam装饰器联合使用。在自定义组件尾随闭包的场景下，子组件有且仅有一个@BuilderParam
 * 用来接收此尾随闭包，且此@BuilderParam不能有参数。
 *
 * 无参的@BuilderParam装饰器，只可以装饰没有参数的自定义构建函数
 * 有参的@BuilderParam装饰器，只可以装饰有参数的自定义构建函数
 *
 */
@Entry
@Component
struct Parent {
  @Builder
  componentBuilder() {
    Text(`乐子哥的构建器`)
  }

  build() {
    Column() {
      // 传递自定义构建器给子组件
      Child({ customBuilderParam: this.componentBuilder })
    }
  }
}

@Component
struct Child {
  @Builder
  customBuilder() {
  }

  // @BuilderParam只能修饰自定义构造函数
  @BuilderParam customBuilderParam: () => void = this.customBuilder

  build() {
    Column() {
      this.customBuilderParam()
    }
  }
}