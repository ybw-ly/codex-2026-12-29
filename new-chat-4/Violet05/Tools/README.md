# 紫藤 04 工程复验

在解压副本根目录运行。替换路径为对应安装位置。原生静帧、PMM、上版输入与回放报告保留快照。生成器针对紫藤原拓扑和命名。

1. 默认无需重做发片。若重新减面，使用 Blender 5.2.4。运行 `blender -b --factory-startup --python-exit-code 1 -P Tools/lod.py -- Tools Tools/Base`。
2. 准备解压的 [MMD Tools 4.5.14](https://github.com/MMD-Blender/blender_mmd_tools/releases/tag/v4.5.14)，所指目录包含 core/pmx/__init__.py。以安装有 numpy、Pillow 的 Python 执行 `python Tools/cook.py Tools/Base <mmd_tools目录>`，然后 `python Tools/motion.py`。前者更新三档 PMX、图集和 Unity 的输入文件，后者生成动作和镜头。
3. 回读 PMX 时将 BLENDER_USER_SCRIPTS 只在当前进程设为包含 addons/mmd_tools 的父目录，并将插件自带的 opencc wheel 解压到独立目录。执行 `blender -b --factory-startup --python-exit-code 1 -P Tools/mmdcheck.py -- <解压后包含opencc的目录> MMD`。
4. 运行 Rebuild.cmd。需已配置可用的 Unity 编辑器与 Windows Standalone 模块。会替换 Generated、Violet.unity、Editor.png 和 Player。只想测试现成程序则运行 TestPlayer.cmd，不依赖编辑器。Verified 为本次交付时的证据。
5. 手动使用的紫藤组件由 VioletRig.cs 驱动。VioletProof.cs 仅在传入 -violetProof 和输出目录时执行测试。批处理使用 D3D11，不能附加 -nographics。距离对照使用给定相机和 LOD Bias 1，测试图由 Camera.Render 输出。普通交互时可关掉自动转头再改角度和笑容。

原头部 10 个材质槽合并为 3 个，按照原 UV 分区排布。头发横向坐标超出 1 的区域靠重复铺放原图保留。脸部阴影使用自定义角度阈值场，并非实测扫描或全角度逐帧手绘。PMX 与 Unity 两套渲染实现各自独立。
