import { ImagePreview } from '@rv/image-preview';

@Entry
@ComponentV2
struct Index {
  @Local private imageList: Array<string> = [
    "https://tc.alcy.cc/i/2024/04/21/6624167024283.webp",
    "https://api.xsot.cn/bing?jump=true",
    "https://tc.alcy.cc/i/2024/04/21/6624167024283.webp",
    "https://api.xsot.cn/bing?jump=true",
    "https://tc.alcy.cc/i/2024/04/21/6624167024283.webp",
    "https://api.xsot.cn/bing?jump=true",
    "https://tc.alcy.cc/i/2024/04/21/6624167024283.webp",
  ]
  private readonly controller = new SwiperController()

  build() {
    Column() {
      Flex() {
        Button("上一页").onClick(() => this.controller.showPrevious())
        Button("下一页").onClick(() => this.controller.showNext())
        Button("跳转到 3 页").onClick(() => this.controller.changeIndex(2))
        Button("添加一页").onClick(() => {
          this.imageList.push("https://tc.alcy.cc/i/2024/04/21/6624167024283.webp")
        })
        Button("删除一页").onClick(() => {
          this.imageList.pop()
        })
      }

      Stack() {
        // 传入自定义 Builder，因尾随闭包形式与该页面共享上下文，
        // 导致内部无法使用 @Provider，所以暂不支持尾随闭包形式，
        /**
         * config: 预览配置
         * data： 预览需要的数据，类型 Object，
         *        由于自定义 builder 的 this 指向问题，在内部使用 this.xxx 获取数据获取不到
         * imagesBuilder: 自定义 Builder，用于构建图片预览
         */
        // 可单独使用 ImagePreview 预览一张图片，ImagePreviewConfig 中有关滚动的配置失效，
        // 若 ImagePreview 作为 ImagePreviewSwiper 子组件，配置的 config 完全失效
        Swiper(this.controller) {
          Repeat(this.imageList).each(repeat => {
            ImagePreview() {
              Image(repeat.item)
            }
          })
        }
      }
      .layoutWeight(1)
      .width("100%")
    }
    .backgroundColor(Color.Pink)
    .height('100%')
    .width('100%')
  }
}