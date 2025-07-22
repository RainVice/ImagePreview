import { ImagePreview, ImagePreviewConfig, ImagePreviewSwiper } from '@rv/image-preview';

@Entry
@ComponentV2
struct Index {
  @Local private imageList: Array<string> = [
    "https://tc.alcy.cc/i/2024/04/21/6624167024283.webp",
    "https://tc.alcy.cc/i/2024/04/21/6624167024283.webp",
    "https://tc.alcy.cc/i/2024/04/21/6624167024283.webp",
  ]
  // 配置属性
  private config = new ImagePreviewConfig()
    .setIndicatorCount(this.imageList.length)
    .setMaxScale(3)
    .setMinScale(0.5)
    .setDoubleClickDefaultScale(3)
    .setInitialIndex(1)
    .setOnScrollIndex((start, end, center) => {
      this.getUIContext()
        .getPromptAction()
        .showToast({ message: "当前图片索引：" + center })
    })
    .setOnClick((index) => this.getUIContext().getPromptAction().showToast({ message: index + "父组件点击了图片" }))
    .setOnLongPress((index) => this.getUIContext().getPromptAction().showToast({ message: index + "长按事件" }))

  build() {
    Column() {
      Flex() {
        Button("上一页").onClick(() => this.config.prevPage())
        Button("下一页").onClick(() => this.config.nextPage())
        Button("跳转到 3 页").onClick(() => this.config.scrollToIndex(2))
        Button("添加一页").onClick(() => {
          this.imageList.push("https://tc.alcy.cc/i/2024/04/21/6624167024283.webp")
          this.config.setIndicatorCount(this.imageList.length)
        })
        Button("删除一页").onClick(() => {
          this.imageList.pop()
          this.config.setIndicatorCount(this.imageList.length)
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
        ImagePreviewSwiper({
          config: this.config,
          data: this, // 这里直接传递组件上下文过去，方便在自定义 Builder 中使用直接获取数据
          imagesBuilder: this.imageChild
        })
      }.layoutWeight(1)
    }
    .backgroundColor(Color.Pink)
    .height('100%')
    .width('100%')
  }

  // 自定义 builder 需要添加一个参数，与预览器的 data 一致，这里使用本组件“Index”作为数据传输
  @Builder
  imageChild(data: Index): void {
    // 内部使用参数
    Repeat(data.imageList).each(repeat => {
      // 可单独使用 ImagePreview 预览一张图片，ImagePreviewConfig 中有关滚动的配置失效，
      // 若 ImagePreview 作为 ImagePreviewSwiper 子组件，配置的 config 完全失效
      ImagePreview({
        config: new ImagePreviewConfig().setOnClick(() => {
          // 使用 ImagePreview 组件包裹需要预览的图片（不只是图片，所有组件理论上都可行），组件比例需要自行调节
          // 由于该组件作为 ImagePreviewSwiper 的子组件，config 失效，点击事件不会触发
          data.getUIContext().getPromptAction().showToast({ message: repeat.index + "子组件点击了图片" })
        })
      }) {
        Stack() {
          Image(repeat.item).fitOriginalSize(true)
          Text(repeat.index.toString()).fontSize(100).fontWeight(FontWeight.Bold).fontColor(Color.Black)
        }
      }
    })
  }
}