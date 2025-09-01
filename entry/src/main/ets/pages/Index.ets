import { ImagePreview, PreviewDirection } from '@rv/image-preview';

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
        Button("跳转到 3 页").onClick(() => this.controller.changeIndex(2, true))
        Button("添加一页").onClick(() => {
          this.imageList.push("https://tc.alcy.cc/i/2024/04/21/6624167024283.webp")
        })
        Button("删除一页").onClick(() => {
          this.imageList.pop()
        })
      }

      Stack() {
        // 无需复杂配置，即写即用，可用于 Swiper 子组件，也可单独使用，内置长按属性
        Swiper(this.controller) {

          // 允许与其他组件混合预览
          Video({
            // http://api.4qb.cn/api/suiji-sp?msg=风景&type=json
            src: "https://too.st/f4w"
          })

          Repeat(this.imageList).each(repeat => {
            // 直接使用 ImagePreview 组件，需要开发者自行处理子组件大小，让组件经可能的显示在容器内，
            // 推荐使用类似 Image 组件的 ImageFit.Contain 效果，在 Api20 以后将会支持任意大小子组件
            ImagePreview({
              config: {
                // 如果设置了 onLongPress 或 onClick 属性，内部组件将不支持单击与长按手势的设置
                onLongPress: () => this.getUIContext().getPromptAction().showToast({ message: "长按了预览器" }),
                onClick: () => this.getUIContext().getPromptAction().showToast({ message: "点击了预览器" }),
                direction: PreviewDirection.Horizontal
              }
            }) {
              Image(repeat.item).width("100%")
                .draggable(false)
                .onClick(() => {
                  // 如果父组件 ImagePreview 设置了 onClick 属性，该事件无法触发
                  this.getUIContext().getPromptAction().showToast({ message: "点击了图片" })
                })
                .priorityGesture(LongPressGesture().onAction(() => {
                  // 如果父组件 ImagePreview 设置了 onLongPress 属性，该事件无法触发
                  this.getUIContext().getPromptAction().showToast({ message: "长按了图片" })
                }))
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