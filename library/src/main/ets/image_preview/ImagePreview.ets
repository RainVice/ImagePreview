import { ANIMATE_TIME, FULL_PERCENT, ImagePreviewGestureTag } from '../common/CommonUtil'
import { ImagePreviewConfig } from '../common/ExportModel'
import { ImagePreviewSize, ImagePreviewState } from './ImagePreviewState'
import { ImagePreviewViewModel } from './ImagePreviewViewModel'

/**
 * 日期：2025/6/7
 */
@ComponentV2
export struct ImagePreview {
  @Param config?: ImagePreviewConfig = undefined
  @BuilderParam imageBuilder: CustomBuilder
  private readonly state: ImagePreviewState = new ImagePreviewState(this.config)
  private readonly viewModel: ImagePreviewViewModel = new ImagePreviewViewModel(this.state)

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
        .animation({ duration: ANIMATE_TIME, curve: Curve.EaseOut })
        .onSizeChange((_, area) => {
          this.state.imageSize = new ImagePreviewSize(area.width as number, area.height as number)
        })
      }
      .clip(true)
      .width(this.config?.width ?? FULL_PERCENT)
      .height(this.config?.height ?? FULL_PERCENT)
      .onSizeChange((_, area) => {
        this.state.previewSize = new ImagePreviewSize(area.width as number, area.height as number)
      })
      .priorityGesture(
        GestureGroup(GestureMode.Exclusive,
          PinchGesture()
            .tag(ImagePreviewGestureTag.Pinch)
            .onActionStart(() => this.viewModel.onPinchStart())
            .onActionUpdate((event) => this.viewModel.onPinchUpdate(event))
            .onActionEnd(() => this.viewModel.onPinchEnd()),
          PanGesture()
            .tag(ImagePreviewGestureTag.Pan)
            .onActionStart(() => this.viewModel.onPanStart())
            .onActionUpdate((event) => this.viewModel.onPanUpdate(event))
            .onActionEnd((event) => this.viewModel.onPanEnd(event)),
          LongPressGesture()
            .tag(ImagePreviewGestureTag.LongPress)
            .onAction((event) => this.viewModel.onLongPress(event)),
          TapGesture({ count: 2 })
            .tag(ImagePreviewGestureTag.DoubleClick)
            .onAction((event) => this.viewModel.onDoubleClick(event)),
          TapGesture()
            .tag(ImagePreviewGestureTag.SingleClick)
            .onAction((event) => this.viewModel.onClick(event))
        )
      )
      .onGestureJudgeBegin((gestureInfo, event) => this.viewModel.onGestureJudgeBegin(gestureInfo, event))
      .onVisibleAreaChange([0, 1], (isExpanding, ratio) => {
        if (this.state.autoReset && !isExpanding && ratio === 0) {
          this.viewModel.reset()
        }
      })
    }
  }
}
