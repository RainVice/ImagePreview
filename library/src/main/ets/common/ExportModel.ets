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
  /**
   * 滚动轴方向，推荐设置指定方向，优化预览体验，默认 PreviewDirection.Both
   * - Both：自由滚动方向，预览时不可操出边界，以应对不同不同方向的滚动
   * - Vertical：垂直滚动，预览时允许水平手势操出边界
   * - Horizontal：水平滚动，预览时允许垂直手势操出边界
   * - None：不滚动，单独使用且不在滚动场景设置
   */
  direction?: PreviewDirection
}

export enum PreviewDirection {
  None = 0b0000,
  Vertical = 0b0001,
  Horizontal = 0b0010,
  Both = Vertical | Horizontal,
}