import { ANIMATE_TIME, FULL_PERCENT } from '../common/CommonUtil'
import { ImagePreviewConfig } from '../common/ExportModel'
import { ImagePreviewGesture } from './ImagePreviewGesture'
import { ImagePreviewPosition, ImagePreviewState } from './ImagePreviewState'
import { ImagePreviewViewModel } from './ImagePreviewViewModel'

/**
 * 日期：2025/6/7
 */
@ComponentV2
export struct ImagePreview {
  @Param config: ImagePreviewConfig = new ImagePreviewConfig()
  @BuilderParam imageBuilder: CustomBuilder
  private readonly state: ImagePreviewState = new ImagePreviewState(this.getUIContext())
  private readonly viewModel: ImagePreviewViewModel = new ImagePreviewViewModel(this.state, this.config)
  private readonly imagePreviewGesture: ImagePreviewGesture = new ImagePreviewGesture({
    onDoubleClick: this.viewModel.onDoubleClick,
    onPinchStart: this.viewModel.onPinchStart,
    onPinchUpdate: this.viewModel.onPinchUpdate,
    onPinchEnd: this.viewModel.onPinchEnd,
    onPanStart: this.viewModel.onPanStart,
    onPanUpdate: this.viewModel.onPanUpdate,
    onPanEnd: this.viewModel.onPanEnd,
    onLongPress: this.viewModel.onLongPress,
    onSingleClick: this.viewModel.onClick
  })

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
        .animation({ duration: ANIMATE_TIME, curve: Curve.Ease })
        .onAreaChange((_, area) => {
          this.state.imageSize = new ImagePreviewPosition(area.width as number, area.height as number)
        })
      }
      .backgroundColor(this.config?.backgroundColor)
      .clip(true)
      .gestureModifier(this.imagePreviewGesture)
      .width(FULL_PERCENT)
      .height(FULL_PERCENT)
      .onAreaChange((_, area) => {
        this.state.previewSize = new ImagePreviewPosition(area.width as number, area.height as number)
      })
    }
  }
}
