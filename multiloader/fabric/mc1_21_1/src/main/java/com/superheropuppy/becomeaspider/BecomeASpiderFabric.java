package com.superheropuppy.becomeaspider;

import com.mojang.brigadier.Command;
import net.fabricmc.api.ClientModInitializer;
import net.fabricmc.fabric.api.client.command.v2.ClientCommandRegistrationCallback;
import net.fabricmc.fabric.api.client.command.v2.FabricClientCommandSource;
import net.minecraft.client.Minecraft;
import net.minecraft.client.renderer.PostChain;
import net.minecraft.network.chat.Component;
import net.minecraft.resources.ResourceLocation;

import static net.fabricmc.fabric.api.client.command.v2.ClientCommandManager.literal;

public final class BecomeASpiderFabric implements ClientModInitializer {
    private static final ResourceLocation SPIDER_SHADER =
            ResourceLocation.withDefaultNamespace("shaders/post/spider.json");
    private static PostChain spiderEffect;

    @Override
    public void onInitializeClient() {
        ClientCommandRegistrationCallback.EVENT.register((dispatcher, registryAccess) ->
                dispatcher.register(literal("spider").executes(context -> toggle(context.getSource()))));
    }

    private static int toggle(FabricClientCommandSource source) {
        Minecraft minecraft = Minecraft.getInstance();
        if (spiderEffect != null && minecraft.gameRenderer.currentEffect() == spiderEffect) {
            minecraft.gameRenderer.shutdownEffect();
            spiderEffect = null;
            source.sendFeedback(Component.literal("Spider eyes shader disabled."));
        } else {
            minecraft.gameRenderer.loadEffect(SPIDER_SHADER);
            spiderEffect = minecraft.gameRenderer.currentEffect();
            source.sendFeedback(Component.literal("Spider eyes shader enabled."));
        }
        return Command.SINGLE_SUCCESS;
    }
}
