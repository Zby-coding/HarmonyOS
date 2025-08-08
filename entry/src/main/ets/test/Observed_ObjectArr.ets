let NextID: number = 1;

/**
 * this.arrA[Math.floor(this.arrA.length/2)] = new Info(..) ：
 * 该状态变量的改变触发2次更新：ForEach：数组项的赋值导致ForEach的itemGenerator
 * 被修改，因此数组项被识别为有更改，ForEach的item builder将执行，创建新的Child组件实例。
 * Child({ label: ViewChild this.arrA[last], info: this.arrA[this.arrA.length-1] })：
 * 上述更改改变了数组中第二个元素，所以绑定this.arrA[1]的Child将被更新。this.arrA.push(new Info(0)) ：
 * 将触发2次不同效果的更新：ForEach：新添加的Info对象对于ForEach是未知的itemGenerator，ForEach的item builder将执行，
 * 创建新的Child组件实例。Child({ label: ViewChild this.arrA[last], info: this.arrA[this.arrA.length-1] })：
 * 数组的最后一项有更改，因此引起第二个Child的实例的更改。对于Child({ label: ViewChild this.arrA[first], info: this.arrA[0] })，
 * 数组的更改并没有触发一个数组项更改的改变，所以第一个Child不会刷新。this.arrA[Math.floor(this.arrA.length/2)].info：@State无法
 * 观察到第二层的变化，但是Info被@Observed装饰，Info的属性的变化将被@ObjectLink观察到。
 */
@Observed
class Info {
  public id: number;
  public info: number;

  constructor(info: number) {
    this.id = NextID++;
    this.info = info;
  }
}

@Component
struct Child {
  // 子组件Child的@ObjectLink的类型是Info
  @ObjectLink info: Info;
  label: string = 'ViewChild';

  build() {
    Row() {
      Button(`ViewChild [${this.label}] this.info.info = ${this.info ? this.info.info : "undefined"}`)
        .width(320)
        .margin(10)
        .onClick(() => {
          this.info.info += 1;
        })
    }
  }
}

@Entry
@Component
struct Parent {
  // Parent中有@State装饰的Info[]
  @State arrA: Info[] = [new Info(0), new Info(0)];

  build() {
    Column() {
      ForEach(this.arrA,
        (item: Info) => {
          Child({ label: `#${item.id}`, info: item })
        },
        (item: Info): string => item.id.toString()
      )
      // 使用@State装饰的数组的数组项初始化@ObjectLink，其中数组项是被@Observed装饰的Info的实例
      Child({ label: `ViewChild this.arrA[first]`, info: this.arrA[0] })
      Child({ label: `ViewChild this.arrA[last]`, info: this.arrA[this.arrA.length-1] })

      Button(`ViewParent: reset array`)
        .width(320)
        .margin(10)
        .onClick(() => {
          this.arrA = [new Info(0), new Info(0)];
        })
      Button(`ViewParent: push`)
        .width(320)
        .margin(10)
        .onClick(() => {
          this.arrA.push(new Info(0));
        })
      Button(`ViewParent: shift`)
        .width(320)
        .margin(10)
        .onClick(() => {
          if (this.arrA.length > 0) {
            this.arrA.shift();
          } else {
            console.log("length <= 0");
          }
        })
      Button(`ViewParent: item property in middle`)
        .width(320)
        .margin(10)
        .onClick(() => {
          this.arrA[Math.floor(this.arrA.length / 2)].info = 10;
        })
      Button(`ViewParent: item property in middle`)
        .width(320)
        .margin(10)
        .onClick(() => {
          this.arrA[Math.floor(this.arrA.length / 2)] = new Info(11);
        })
    }
  }
}