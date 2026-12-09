package game.modules.activity.view.win.guildDefend
{
   import flash.events.MouseEvent;
   import game.data.MainData;
   import game.manager.UIManager;
   import game.xmlParsers.activity.ActivityManager;
   import game.xmlParsers.activity.categoryActivity.GuildDefendActi;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.button.Button;
   import mmo.ui.control.label.Label;
   import mmo.ui.control.window.PopUpWindow;
   import mx.utils.StringUtil;
   import util.Globalization;
   
   public class GuildDefendChallengeInfo extends PopUpWindow
   {
      
      public static const NAME:String = "game.modules.activity.view.win.help.GuildDefendChallengeInfo";
      
      public function GuildDefendChallengeInfo()
      {
         super(300,160);
         this.isLive = false;
         this.title = Globalization.getString("activity.130");
         this.addUI();
      }
      
      private function addUI() : void
      {
         var _loc1_:UISkin = UIManager.getUISkin("pane_bg_light");
         _loc1_.setSize(275,80);
         _loc1_.x = 7;
         pane.addChild(_loc1_);
         var _loc2_:GuildDefendActi = ActivityManager.getActivityByID(17) as GuildDefendActi;
         var _loc3_:String = "";
         var _loc4_:String = "";
         if(Boolean(_loc2_) && _loc2_.isActive())
         {
            _loc3_ = StringUtil.substitute(Globalization.getString("activity.128"),MainData.getInstance().guildData.guildboss_level);
            _loc4_ = StringUtil.substitute(Globalization.getString("activity.129"),MainData.getInstance().guildData.guildboss_lvup_needcount);
         }
         else
         {
            _loc3_ = StringUtil.substitute(Globalization.getString("activity.137"),MainData.getInstance().guildData.guildboss_level);
            _loc4_ = StringUtil.substitute(Globalization.getString("activity.138"),MainData.getInstance().guildData.guildboss_lvup_needcount);
         }
         var _loc5_:Label = new Label(_loc3_,TextFormatLib.format_0xFFED89_12px);
         _loc5_.x = 78;
         _loc5_.y = 20;
         pane.addChild(_loc5_);
         var _loc6_:Label = new Label(_loc4_,TextFormatLib.format_0xFFED89_12px);
         _loc6_.x = 30;
         _loc6_.y = 45;
         pane.addChild(_loc6_);
         var _loc7_:Button = new Button(Globalization.queding,null,75);
         _loc7_.x = 110;
         _loc7_.y = 85;
         pane.addChild(_loc7_);
         _loc7_.addEventListener(MouseEvent.CLICK,this.onMouseClickHandler);
      }
      
      private function onMouseClickHandler(param1:MouseEvent) : void
      {
         this.close();
      }
   }
}

