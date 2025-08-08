import { Food, FoodList } from './FoodData';
import router from '@ohos.router';

interface RouteParams {
  id: string; // 分类ID
  title?: string; // 分类标题
}

@Entry
@Component
struct CategoryPage {
  // 当前分类的食物列表
  @State foods: Food[] = [];
  // 接收路由参数
  @State categoryId: string = '';
  @State title: string = '';
  @State cover: string = '';

  aboutToAppear(): void {
    // 接收路由传递而来的数据
    const params = router.getParams() as RouteParams;
    if (params) {
      this.categoryId = params.id;
      this.title = params.title || '';

      // 筛选出当前分类的食物
      this.filterFoodsByCategory();

      // 如果没有传入封面，使用第一道菜的图片作为封面
      if (this.foods.length > 0) {
        this.cover = this.foods[0].cover;
      }
    }
  }

  // 根据分类ID筛选食物
  filterFoodsByCategory(): void {
    this.foods = FoodList.filter((food: Food) => {
      return food.categoryId === this.categoryId;
    });
  }

  build() {
    Column() {
      // 顶部 - 传递分类标题和封面图
      TopCom({
        title: this.title,
        cover: this.cover,
        onBack: () => router.back()
      })

      // 食物列表
      List({ space: 20 }) {
        ForEach(this.foods, (food: Food) => {
          ListItem() {
            Row() {
              // 食物图片
              Image(food.cover)
                .width(150)
                .height(110)
                .borderRadius(10)
                .objectFit(ImageFit.Cover)

              Column() {
                // 食物名称
                Text(food.title)
                  .fontSize(16)
                  .fontWeight(FontWeight.Bold)

                // 评分和制作人数
                Text() {
                  Span(`评分:${food.score}    `)
                  Span(`${food.count}人做过`)
                }
                .fontSize(12)

                // 作者信息
                Row({ space: 10 }) {
                  Image(food.author.avatar)
                    .width(20)
                    .height(20)
                    .borderRadius(10)
                    .objectFit(ImageFit.Cover)

                  Text(food.author.nickname)
                    .fontSize(10)
                    .fontColor(Color.Gray)
                }
              }
              .alignItems(HorizontalAlign.Start)
              .justifyContent(FlexAlign.SpaceBetween)
              .layoutWeight(1)
              .padding({ top: 5, bottom: 5, left: 10 })
              .height(110)
            }
          }
        })
      }
      .padding(20)
      .layoutWeight(1)
    }
    .width('100%')
    .height('100%')
  }
}

@Component
struct TopCom {
  @Prop title: string; // 分类标题
  @Prop cover: string; // 封面图片
  private onBack: () => void = () => {
  }; // 返回回调

  build() {
    Stack() {
      // 顶部封面
      Image(this.cover)
        .height('100%')
        .width('100%')
        .objectFit(ImageFit.Cover)

      // 半透明遮罩
      Column() {
        // 返回按钮
        Image($r('app.media.ic_public_arrow_left'))
          .onClick(() => this.onBack())
          .fillColor(Color.White)
          .width(30)
          .height(30)
          .margin({ bottom: 10 })

        // 分类标题
        Text(this.title)
          .fontColor(Color.White)
          .fontSize(30)
          .fontWeight(FontWeight.Bold)
      }
      .justifyContent(FlexAlign.Start)
      .alignItems(HorizontalAlign.Start)
      .padding(20)
      .backgroundColor('rgba(0,0,0,0.4)')
      .width('100%')
      .height('100%')
    }
    .height(220)
  }
}
