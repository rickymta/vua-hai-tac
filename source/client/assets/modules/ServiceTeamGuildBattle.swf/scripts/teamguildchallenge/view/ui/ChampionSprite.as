package teamguildchallenge.view.ui
{
   import flash.display.MovieClip;
   import flash.display.Sprite;
   import game.manager.AssetManager;
   import game.manager.UIManager;
   import mmo.ext.filter.FilterLib;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.UISprite;
   import mmo.ui.control.label.Label;
   import mx.utils.StringUtil;
   import teamguildchallenge.proxy.GuildFightInfo;
   import util.Globalization;
   import util.createLabel;
   
   public class ChampionSprite extends Sprite
   {
      
      public var txt_team_name:Label;
      
      public var txt_server_name:Label;
      
      public var txt_fightForce:Label;
      
      public var playMcSp:UISprite;
      
      public function ChampionSprite()
      {
         super();
         this.playMcSp = new UISprite();
         addChild(this.playMcSp);
         var _loc1_:UISkin = UIManager.getUISkin("challeng_Win");
         _loc1_.x = 21;
         _loc1_.y = 0;
         addChild(_loc1_);
         _loc1_ = UIManager.getUISkin("guildWar_winbg");
         _loc1_.x = 0;
         _loc1_.y = 32.1;
         addChild(_loc1_);
         this.txt_server_name = createLabel("",12,50,96,this,"center",TextFormatLib.format_0xFFFFFF_12px,[FilterLib.glow_0x272727]);
         addChild(this.txt_server_name);
         this.txt_team_name = createLabel("",12,80,96,this,"center",TextFormatLib.format_0xFFE432_14px_bold,[FilterLib.glow_0x272727]);
         addChild(this.txt_team_name);
         this.txt_fightForce = createLabel("",12,110,96,this,"center",TextFormatLib.format_0x00FF00_12px,[FilterLib.glow_0x272727]);
         addChild(this.txt_fightForce);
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
      
      public function setData(param1:GuildFightInfo) : void
      {
         var _loc3_:* = undefined;
         this.txt_team_name.text = param1.teamName;
         this.txt_server_name.text = param1.serverName;
         var _loc2_:int = 0;
         for each(_loc3_ in param1.data.team_members)
         {
            _loc2_ += _loc3_.fight_force;
         }
         this.txt_fightForce.text = StringUtil.substitute(Globalization.getString("guildService.10"),_loc2_.toString());
      }
      
      public function clearInfo() : void
      {
         this.txt_team_name.text = "";
         this.txt_server_name.text = "";
         this.txt_fightForce.text = "";
      }
   }
}

