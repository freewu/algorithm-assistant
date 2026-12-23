/// 全应用共用的固定文案。
abstract final class S {
  static const String appTitle = '算法助手';
  static const String appSubtitle = '算法演示 · 代码模板 · 学习助手';

  static const String navDemos = '演示';
  static const String navTemplates = '模板';
  static const String navSettings = '设置';

  static const String demosTitle = '算法演示';
  static const String demosOffline = '全部离线运行';
  static const String demosPinned = '置顶演示';
  static const String demosOthers = '全部演示';
  static const String demosAll = '全部';
  static const String demosEmpty = '没有符合条件的演示';
  static const String demoPin = '置顶';
  static const String demoUnpin = '取消置顶';
  static String demoPinLimit(int limit) => '置顶已满，最多可置顶 $limit 个，可在设置中调整上限';
  static String demosCount(int count) => '$count 个演示';
  static String pinnedCount(int count, int limit) => '已置顶 $count / $limit';

  static const String templatesTitle = '代码模板';
  static const String templatesSubtitle = '常用算法实现，即拿即用';
  static const String templatesSearchHint = '搜索算法名称或关键字';
  static const String templatesEmpty = '没有匹配的模板';
  static const String templatesLanguage = '语言';
  static const String templatesCopy = '复制代码';
  static const String templatesCopied = '代码已复制到剪贴板';
  static const String templatesOpenDemo = '查看演示';
  static const String templatesShowCode = '查看代码';
  static const String templatesHideCode = '收起代码';
  static const String templatesLines = '行';
  static String templatesCount(int count) => '$count 个模板';

  static const String settingsTitle = '设置';
  static const String settingsSubtitle = '主题、演示偏好与关于';
  static const String settingsAppearance = '外观';
  static const String settingsThemeMode = '主题模式';
  static const String settingsAppearanceHint = '切换浅色或深色配色，所有页面即时生效。';
  static const String settingsDemoPrefs = '演示偏好';
  static const String settingsDemoSpeed = '默认播放速度';
  static const String settingsDemoSize = '默认数据规模';
  static const String settingsDemoPrefsHint = '新建排序 / 查找演示时使用，演示页内仍可随时调整。';
  static const String settingsPinned = '置顶演示';
  static const String settingsPinnedLimit = '置顶数量上限';
  static const String settingsPinnedHint = '演示卡片右上角的图钉可以置顶常用算法，置顶项排在演示页最前面。';
  static const String settingsTemplate = '模板默认语言';
  static const String settingsTemplateHint = '打开模板页时默认选中的编程语言。';
  static const String settingsAbout = '关于';
  static const String settingsReset = '恢复默认设置';
  static const String settingsResetConfirm = '确定要恢复默认设置吗？置顶、主题与演示偏好都会被重置。';
  static const String settingsResetDone = '已恢复默认设置';
  static const String cancel = '取消';
  static const String confirm = '确定';
  static const String aboutDescription =
      '算法助手是一个离线算法学习工具：通过分步动画演示经典算法的执行过程，'
      '同步高亮伪代码与复杂度信息，并提供多语言参考实现模板。';
  static const String aboutVersion = '版本';
  static const String aboutRepo = '仓库';
  static const String aboutRepoAction = '复制仓库地址';
  static const String aboutLinkCopied = '仓库地址已复制';
  static const String settingsFootnote = '全部计算与演示均在本地完成';

  static const String play = '播放';
  static const String pause = '暂停';
  static const String step = '单步';
  static const String prevStep = '上一步';
  static const String nextStep = '下一步';
  static const String reset = '重置';
  static const String random = '随机';
  static const String clear = '清除';
  static const String run = '运行';
  static const String speed = '速度';
  static const String size = '大小';
  static const String customInput = '自定义输入（逗号或空格分隔）';
  static const String apply = '应用';
  static const String pseudoCode = '伪代码';
  static const String complexity = '复杂度';
  static const String legend = '图例';
  static const String progress = '进度';
  static const String inputInvalid = '请输入至少 2 个有效数字';
  static const String noData = '还没有数据';
  static const String cannotUndo = '已经回到起点';
}
