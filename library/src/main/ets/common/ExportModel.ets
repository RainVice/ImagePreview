/**
 * 日期：2025/6/7
 */
export interface ImagePreviewConfig {
  /**
   * 双击缩放比例，默认 5
   */
  doubleClickDefaultScale?: number
  /**
   * 最大缩放比例，默认 5
   */
  maxScale?: number
  /**
   * 最小缩放比例，默认 1
   */
  minScale?: number
  /**
   * 长按事件，若设置了该属性，子组件将不支持长按事件
   */
  onLongPress?: (event: GestureEvent) => void
  /**
   * 单击事件，若设置了该属性，子组件将不支持单击事件
   */
  onClick?: (event: GestureEvent) => void
  /**
   * 宽，默认 100%
   */
  width?: Length | LayoutPolicy
  /**
   * 高，默认 100%
   */
  height?: Length | LayoutPolicy
  /**
   * 自动重置，默认 true
   */
  autoReset?: boolean
}