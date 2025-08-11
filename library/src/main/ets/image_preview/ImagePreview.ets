import { ANIMATE_TIME, FULL_PERCENT, ImagePreviewGestureTag } from '../common/CommonUtil'
import { ImagePreviewConfig } from '../common/ExportModel'
import { ImagePreviewPosition, ImagePreviewState } from './ImagePreviewState'
import { ImagePreviewViewModel } from './ImagePreviewViewModel'

/**
 * 日期：2025/6/7
 */
@ComponentV2
export struct ImagePreview {
  @Param config: ImagePreviewConfig = new ImagePreviewConfig()
  @BuilderParam imageBuilder: CustomBuilder
  private readonly state: ImagePreviewState = new ImagePreviewState()
  private readonly viewModel: ImagePreviewViewModel = new ImagePreviewViewModel(this.state, this.config)

  build() {
    if (this.imageBuilder) {
      Stack() {
        Stack() {
          this.imageBuilder()
        }
        .scale({
          x: this.state.scale,
          y: this.state.scale,
          centerX: 0,
          centerY: 0
        })
        .translate(this.state.offset)
        .animation({ duration: ANIMATE_TIME, curve: Curve.LinearOutSlowIn })
        .onAreaChange((_, area) => {
          this.state.imageSize = new ImagePreviewPosition(area.width as number, area.height as number)
        })
      }
      .backgroundColor(this.config?.backgroundColor)
      .clip(true)
      .width(FULL_PERCENT)
      .height(FULL_PERCENT)
      .onAreaChange((_, area) => {
        this.state.previewSize = new ImagePreviewPosition(area.width as number, area.height as number)
      })
      .priorityGesture(
        GestureGroup(GestureMode.Exclusive,
          PinchGesture()
            .tag(ImagePreviewGestureTag.Pinch)
            .onActionStart(this.viewModel.onPinchStart)
            .onActionUpdate(this.viewModel.onPinchUpdate)
            .onActionEnd(this.viewModel.onPinchEnd),
          PanGesture()
            .tag(ImagePreviewGestureTag.Pan)
            .onActionStart(this.viewModel.onPanStart)
            .onActionUpdate(this.viewModel.onPanUpdate)
            .onActionEnd(this.viewModel.onPanEnd),
          LongPressGesture()
            .tag(ImagePreviewGestureTag.LongPress)
            .onAction(this.viewModel.onLongPress),
          TapGesture({ count: 2 })
            .tag(ImagePreviewGestureTag.DoubleClick)
            .onAction(this.viewModel.onDoubleClick),
          TapGesture()
            .tag(ImagePreviewGestureTag.SingleClick)
            .onAction(this.viewModel.onClick)
        )
      )
      .onGestureJudgeBegin(this.viewModel.onGestureJudgeBegin)
    }
  }
}
