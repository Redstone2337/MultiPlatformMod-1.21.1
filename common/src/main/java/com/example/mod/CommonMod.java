package com.example.mod;

import org.slf4j.Logger;
import org.slf4j.LoggerFactory;

/**
 * Common模块的主类
 * 包含跨平台共享的逻辑和初始化
 */
public class CommonMod {
    public static final String MOD_ID = "apm";
    public static final String MOD_NAME = "MultiPlatform Mod";
    public static final Logger LOGGER = LoggerFactory.getLogger(MOD_ID);
    
    /**
     * 初始化Common模块
     */
    public static void init() {
        LOGGER.info("Initializing {} Common Module", MOD_NAME);
        
        LOGGER.info("{} Common Module initialized successfully", MOD_NAME);
    }
}