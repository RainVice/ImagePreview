/**
 * 日期：2025/6/7
 */
@ComponentV2
export struct ImagePreviewSwiper {

  @BuilderParam imagesBuilder: CustomBuilder

  build() {
    if (this.imagesBuilder) {
      Swiper() {
        this.imagesBuilder()
      }
    }
  }
}