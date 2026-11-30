package com.superheropuppy.becomeaspider;

import com.mojang.brigadier.Command;
import net.minecraft.client.Minecraft;
import net.minecraft.commands.CommandSourceStack;
import net.minecraft.commands.Commands;
import net.minecraft.network.chat.Component;
import net.minecraft.resources.ResourceLocation;
import net.neoforged.api.distmarker.Dist;
import net.neoforged.bus.api.SubscribeEvent;
import net.neoforged.fml.common.EventBusSubscriber;
import net.neoforged.fml.common.Mod;
import net.neoforged.neoforge.client.event.RegisterClientCommandsEvent;

@Mod(value = BecomeASpider.MOD_ID, dist = Dist.CLIENT)
@EventBusSubscriber(modid = BecomeASpider.MOD_ID, value = Dist.CLIENT)
public final class BecomeASpider {
    public static final String MOD_ID = "become_a_spider";
    private static final ResourceLocation SPIDER_SHADER =
            ResourceLocation.withDefaultNamespace("spider");

    @SubscribeEvent
    public static void registerClientCommands(RegisterClientCommandsEvent event) {
        event.getDispatcher().register(Commands.literal("spider")
                .executes(context -> toggle(context.getSource())));
    }

    private static int toggle(CommandSourceStack source) {
        Minecraft minecraft = Minecraft.getInstance();
        if (SPIDER_SHADER.equals(minecraft.gameRenderer.currentPostEffect())) {
            minecraft.gameRenderer.clearPostEffect();
            source.sendSuccess(() -> Component.literal("Spider eyes shader disabled."), false);
        } else {
            minecraft.gameRenderer.setPostEffect(SPIDER_SHADER);
            source.sendSuccess(() -> Component.literal("Spider eyes shader enabled."), false);
        }
        return Command.SINGLE_SUCCESS;
    }
}
