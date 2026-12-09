package challenge.mvc.view.ui
{
   import challenge.mvc.proxy.UserFightInfo;
   import flash.display.MovieClip;
   import flash.display.Sprite;
   import game.data.group.HeroDataUtil;
   import game.manager.AssetManager;
   import game.manager.UIManager;
   import game.manager.UrlManager;
   import mmo.ext.filter.FilterLib;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.container.Icon;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.UISprite;
   import mmo.ui.control.label.Label;
   
   public class ChampionSprite extends Sprite
   {
      
      public var txt_champ_name:Label;
      
      public var icon:Icon;
      
      public var playMcSp:UISprite;
      
      public function ChampionSprite()
      {
         super();
         this.playMcSp = new UISprite();
         addChild(this.playMcSp);
         var _loc1_:UISkin = UIManager.getUISkin("challeng_VS");
         _loc1_.x = 10;
         _loc1_.y = 144.95;
         addChild(_loc1_);
         _loc1_ = UIManager.getUISkin("challeng_Win");
         _loc1_.x = 16.05;
         _loc1_.y = 0;
         addChild(_loc1_);
         _loc1_ = UIManager.getUISkin("challeng_iconBg");
         _loc1_.x = 0;
         _loc1_.y = 32.1;
         addChild(_loc1_);
         _loc1_ = UIManager.getUISkin("icon_bg");
         _loc1_.x = 18.05;
         _loc1_.y = 50.1;
         addChild(_loc1_);
         this.icon = new Icon();
         this.icon.x = 18.05;
         this.icon.y = 50.1;
         addChild(this.icon);
         this.txt_champ_name = new Label("",TextFormatLib.format_0xFFB932_12px,[FilterLib.glow_0x272727]);
         this.txt_champ_name.autoSize = "center";
         this.txt_champ_name.x = 12;
         this.txt_champ_name.y = 118;
         this.txt_champ_name.width = 81;
         addChild(this.txt_champ_name);
      }
      
      public function playMC() : void
      {
         var mc:MovieClip = null;
         var over:Function = null;
         over = function():void
         {
            mc.addFrameScript(mc.totalFrames - 1,null);
            mc.stop();
            mc.parent && playMcSp.removeChild(mc);
         };
         this.playMcSp.clearAllChild(this.playMcSp);
         mc = AssetManager.getMc("challenge.ChampionMC");
         mc.x = 53;
         mc.y = 97.05;
         this.playMcSp.addChild(mc);
         mc.addFrameScript(mc.totalFrames - 1,over);
      }
      
      public function setData(param1:UserFightInfo) : void
      {
         this.icon.clear();
         this.icon.setData(UrlManager.getHeroUrl(HeroDataUtil.indexHeroBigHeadImgBytid(param1.htid)));
         this.txt_champ_name.text = param1.uname;
      }
      
      public function clearInfo() : void
      {
         this.txt_champ_name.text = "";
         this.icon.clear();
      }
   }
}

