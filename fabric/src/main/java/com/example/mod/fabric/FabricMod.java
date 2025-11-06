package com.example.mod.fabric;

import com.example.mod.CommonMod;
import net.fabricmc.api.ModInitializer;
import net.fabricmc.fabric.api.event.lifecycle.v1.ServerLifecycleEvents;

/**
 * Fabric平台的模组主类
 * 负责Fabric特定的初始化和事件处理
 */
public class FabricMod implements ModInitializer {
    
    @Override
    public void onInitialize() {
        CommonMod.LOGGER.info("Initializing {} for Fabric", CommonMod.MOD_NAME);
        
        // 初始化Common模块
        CommonMod.init();
        
        // 注册Fabric特定的事件
        registerEvents();
        
        // 注册Fabric特定的内容
        registerFabricContent();
        
        CommonMod.LOGGER.info("{} Fabric module initialized successfully", CommonMod.MOD_NAME);
    }
    
    /**
     * 注册Fabric事件
     */
    private void registerEvents() {
        // 服务器启动事件
        ServerLifecycleEvents.SERVER_STARTING.register(server -> {
            CommonMod.LOGGER.info("Server is starting...");
        });
    }
    
    /**
     * 注册Fabric特定的内容
     */
    private void registerFabricContent() {
        CommonMod.LOGGER.info("Registering Fabric-specific content...");
        
        // 这里可以添加Fabric API特定的功能
        // 例如：屏幕处理器、网络处理、自定义渲染等
        
        CommonMod.LOGGER.info("Fabric-specific content registered");
    }
}