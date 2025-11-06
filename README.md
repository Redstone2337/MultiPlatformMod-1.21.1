# Minecraft 1.21.1 双端模组项目模板

这是一个专业的Minecraft 1.21.1 NeoForge与Fabric双端跨端模组项目模板，不依赖Architectury API，采用原生Gradle多模块项目结构。

## 项目特色

- **双端支持**: 同时支持NeoForge和Fabric加载器
- **无Architectury依赖**: 纯原生实现，更好的控制和性能
- **Common模块**: 共享代码和mixin在common模块中统一管理
- **现代构建**: 使用Gradle 9.1.0+和现代构建实践
- **开发友好**: 完整的开发环境配置和文档

## 项目结构

```
MultiPlatformMod/
├── common/                    # 共享代码模块
│   ├── src/main/java/
│   │   └── com/example/mod/
│   │       ├── CommonMod.java      # 通用模组主类
│   │       └── mixin/              # Mixin文件目录
│   │           └── ExampleMixin.java
│   └── build.gradle
├── fabric/                    # Fabric特定模块
│   ├── src/main/java/
│   │   └── com/example/mod/
│   │       └── FabricMod.java      # Fabric模组主类
│   └── build.gradle
├── neoforge/                  # NeoForge特定模块
│   ├── src/main/java/
│   │   └── com/example/mod/
│   │       └── NeoForgeMod.java    # NeoForge模组主类
│   └── build.gradle
├── build.gradle              # 根项目构建文件
├── gradle.properties         # 项目属性配置
├── settings.gradle           # Gradle设置文件
└── README.md                 # 项目文档
```

## 快速开始

### 环境要求
- Java 21+
- Gradle 8.10+
- Minecraft 1.21.1开发环境

### 构建项目
```bash
# 构建所有模块
./gradlew build

# 构建特定模块
./gradlew :common:build
./gradlew :fabric:build
./gradlew :neoforge:build
```

### 运行开发环境
```bash
# 运行Fabric开发客户端
./gradlew :fabric:runClient

# 运行NeoForge开发客户端
./gradlew :neoforge:runClient
```

## 开发指南

### 添加共享代码
将双端通用的代码放在`common`模块中，包括：
- 物品、方块、实体注册
- 游戏逻辑和算法
- Mixin类（修改原版代码）
- 工具类和辅助方法

### 添加平台特定代码
- **Fabric模块**: Fabric API特定的功能、事件处理
- **NeoForge模块**: NeoForge特定的功能、事件处理、数据生成

### Mixin开发
所有Mixin文件都应放在`common`模块中，因为双端都需要修改相同的原版代码。

## 配置说明

### gradle.properties
- `minecraft_version`: Minecraft版本 (1.21.1)
- `mappings_version`: 映射版本
- `fabric_loader_version`: Fabric加载器版本
- `fabric_api_version`: Fabric API版本
- `neoforge_version`: NeoForge版本

### 构建配置
每个模块都有独立的`build.gradle`文件，配置了：
- 依赖管理
- Mixin配置
- 资源处理
- 发布配置

## 许可证

本项目采用MIT许可证，详情请参阅LICENSE文件。

## 贡献

欢迎提交Issue和Pull Request来改进这个项目模板。