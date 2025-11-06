# 开发指南

## 项目概述

这是一个Minecraft 1.21.1的双端模组项目模板，支持NeoForge和Fabric，不依赖Architectury API。

## 开发环境设置

### 1. 环境要求
- **Java 21+**: 确保安装了Java 21或更高版本
- **IDE**: 推荐使用IntelliJ IDEA或Eclipse
- **Git**: 用于版本控制

### 2. 项目导入
```bash
# 克隆项目
git clone <your-repo-url>
cd MultiPlatformMod

# 导入到IDE
# IntelliJ IDEA: File -> Open -> 选择build.gradle
# Eclipse: File -> Import -> Gradle Project
```

### 3. 构建项目
```bash
# 构建所有模块
./gradlew build

# 构建特定模块
./gradlew :common:build
./gradlew :fabric:build
./gradlew :neoforge:build
```

## 开发工作流

### 1. 添加新功能

#### 通用功能 (添加到Common模块)
```java
// 在common模块中添加
package com.example.mod;

public class NewFeature {
    public static void init() {
        // 通用逻辑
    }
}
```

#### 平台特定功能
```java
// Fabric模块
package com.example.mod;

public class FabricSpecificFeature {
    public static void init() {
        // Fabric特定逻辑
    }
}

// NeoForge模块
package com.example.mod;

public class NeoForgeSpecificFeature {
    public static void init() {
        // NeoForge特定逻辑
    }
}
```

### 2. 添加Mixin

所有Mixin都应该添加到`common`模块中：

```java
// common/src/main/java/com/example/mod/mixin/NewMixin.java
package com.example.mod.mixin;

import com.example.mod.CommonMod;
import net.minecraft.server.MinecraftServer;
import org.spongepowered.asm.mixin.Mixin;
import org.spongepowered.asm.mixin.injection.At;
import org.spongepowered.asm.mixin.injection.Inject;
import org.spongepowered.asm.mixin.injection.callback.CallbackInfo;

@Mixin(MinecraftServer.class)
public class NewMixin {
    
    @Inject(method = "loadLevel", at = @At("HEAD"))
    private void onLoadLevel(CallbackInfo ci) {
        CommonMod.LOGGER.info("Server is loading level");
    }
}
```

然后在`multiplatformmod.mixins.json`中添加：
```json
{
  "mixins": [
    "ExampleMixin",
    "NewMixin"
  ]
}
```

### 3. 注册物品/方块

#### 在Common模块中定义
```java
// common/src/main/java/com/example/mod/registry/ModItems.java
package com.example.mod.registry;

import com.example.mod.CommonMod;
import net.minecraft.world.item.Item;
import net.minecraft.core.Registry;
import net.minecraft.resources.ResourceKey;

public class ModItems {
    public static final ResourceKey<Item> EXAMPLE_ITEM = 
        ResourceKey.create(Registry.ITEM, CommonMod.id("example_item"));
    
    public static void init() {
        // 注册逻辑
    }
}
```

#### 在Fabric模块中注册
```java
// fabric/src/main/java/com/example/mod/fabric/FabricRegistry.java
package com.example.mod.fabric;

import com.example.mod.registry.ModItems;
import net.fabricmc.fabric.api.item.v1.FabricItemSettings;
import net.minecraft.world.item.Item;
import net.fabricmc.fabric.api.itemgroup.v1.ItemGroupEvents;

public class FabricRegistry {
    public static void registerItems() {
        Registry.register(Registry.ITEM, ModItems.EXAMPLE_ITEM, 
            new Item(new FabricItemSettings()));
    }
}
```

#### 在NeoForge模块中注册
```java
// neoforge/src/main/java/com/example/mod/neoforge/NeoForgeRegistry.java
package com.example.mod.neoforge;

import com.example.mod.registry.ModItems;
import net.neoforged.neoforge.registries.DeferredRegister;
import net.minecraft.world.item.Item;

public class NeoForgeRegistry {
    public static final DeferredRegister<Item> ITEMS = 
        DeferredRegister.create(Registry.ITEM, CommonMod.MOD_ID);
    
    public static final Supplier<Item> EXAMPLE_ITEM = 
        ITEMS.register("example_item", () -> new Item(new Item.Properties()));
}
```

## 调试和测试

### 1. 运行开发环境

#### Fabric
```bash
# 运行Fabric客户端
./gradlew :fabric:runClient

# 运行Fabric服务器
./gradlew :fabric:runServer
```

#### NeoForge
```bash
# 运行NeoForge客户端
./gradlew :neoforge:runClient

# 运行NeoForge服务器
./gradlew :neoforge:runServer
```

### 2. 调试技巧

- 使用IDE的调试功能
- 添加日志输出：`CommonMod.LOGGER.debug("Debug message")`
- 使用断点调试Mixin代码
- 检查生成的refmap文件

### 3. 测试建议

1. **功能测试**: 确保功能在两个平台都正常工作
2. **兼容性测试**: 测试与其他模组的兼容性
3. **性能测试**: 检查对游戏性能的影响
4. **多人测试**: 测试多人游戏功能

## 发布流程

### 1. 版本管理

在`gradle.properties`中更新版本号：
```properties
mod_version=1.1.0
```

### 2. 构建发布版本
```bash
# 构建所有平台
./gradlew buildAll

# 生成的文件在：
# common/build/libs/
# fabric/build/libs/
# neoforge/build/libs/
```

### 3. 发布到Mod平台

- **CurseForge**: 上传Fabric和NeoForge版本
- **Modrinth**: 支持多平台发布
- **GitHub Releases**: 发布源代码和构建文件

## 常见问题

### 1. Mixin不生效
- 检查Mixin配置文件
- 确保Mixin类在正确的包中
- 验证目标类和方法名

### 2. 依赖冲突
- 检查`build.gradle`中的依赖版本
- 使用`./gradlew dependencies`查看依赖树
- 排除冲突的依赖

### 3. 运行问题
- 确保Java版本正确
- 检查Minecraft版本匹配
- 验证mod加载器版本

## 最佳实践

1. **代码组织**
   - 保持Common模块的平台无关性
   - 使用抽象接口分离平台特定代码
   - 遵循单一职责原则

2. **性能优化**
   - 避免在tick事件中执行重操作
   - 使用缓存减少重复计算
   - 合理使用日志级别

3. **兼容性**
   - 测试不同Minecraft版本
   - 考虑与其他模组的兼容性
   - 提供配置选项

4. **文档**
   - 为公共API添加JavaDoc
   - 记录重要的设计决策
   - 提供使用示例

## 获取帮助

- 查看项目文档
- 提交Issue到GitHub
- 参与社区讨论
- 查看官方文档