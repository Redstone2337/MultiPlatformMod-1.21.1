#!/bin/bash

echo "=== MultiPlatform Mod 项目验证 ==="
echo

# 检查必要的文件和目录
echo "1. 检查项目结构..."
required_files=(
    "build.gradle"
    "settings.gradle"
    "gradle.properties"
    "README.md"
    "LICENSE"
    ".gitignore"
    "common/build.gradle"
    "common/src/main/java/com/example/mod/CommonMod.java"
    "common/src/main/java/com/example/mod/mixin/ExampleMixin.java"
    "common/src/main/resources/multiplatformmod.mixins.json"
    "fabric/build.gradle"
    "fabric/src/main/java/com/example/mod/FabricMod.java"
    "fabric/src/main/resources/fabric.mod.json"
    "neoforge/build.gradle"
    "neoforge/src/main/java/com/example/mod/NeoForgeMod.java"
    "neoforge/src/main/resources/META-INF/mods.toml"
)

missing_files=()
for file in "${required_files[@]}"; do
    if [ ! -f "$file" ]; then
        missing_files+=("$file")
    fi
done

if [ ${#missing_files[@]} -eq 0 ]; then
    echo "✓ 所有必需文件都存在"
else
    echo "✗ 缺少以下文件:"
    for file in "${missing_files[@]}"; do
        echo "  - $file"
    done
fi

echo
echo "2. 检查Gradle配置..."
if [ -f "gradle/wrapper/gradle-wrapper.properties" ]; then
    echo "✓ Gradle wrapper配置存在"
else
    echo "✗ 缺少Gradle wrapper配置"
fi

echo
echo "3. 检查Mixin配置..."
if grep -q "ExampleMixin" "common/src/main/resources/multiplatformmod.mixins.json"; then
    echo "✓ Mixin配置正确"
else
    echo "✗ Mixin配置可能有问题"
fi

echo
echo "4. 检查模组ID一致性..."
mod_id_count=$(grep -r "mod_id.*multiplatformmod" . --include="*.gradle" --include="*.properties" | wc -l)
if [ $mod_id_count -ge 3 ]; then
    echo "✓ 模组ID在多个文件中一致设置"
else
    echo "✗ 模组ID设置可能不一致"
fi

echo
echo "5. 检查Java版本..."
java_version=$(grep "JavaLanguageVersion.of" common/build.gradle | head -1)
if [[ $java_version == *"21"* ]]; then
    echo "✓ Java 21版本配置正确"
else
    echo "✗ Java版本配置可能有问题"
fi

echo
echo "=== 验证完成 ==="
echo
echo "项目结构验证结果:"
if [ ${#missing_files[@]} -eq 0 ]; then
    echo "✓ 项目结构完整，可以开始开发！"
    echo
    echo "下一步建议:"
    echo "1. 运行: ./gradlew build 测试构建"
    echo "2. 运行: ./gradlew :fabric:runClient 测试Fabric环境"
    echo "3. 运行: ./gradlew :neoforge:runClient 测试NeoForge环境"
else
    echo "✗ 请检查缺失的文件并重新验证"
fi