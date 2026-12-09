package treasure.ui
{
   import game.manager.UIManager;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.UISprite;
   import mmo.ui.control.label.Label;
   import util.Globalization;
   
   public class CtrlRobTip extends UISprite
   {
      
      public var lblName:Label;
      
      public var lblLevel:Label;
      
      public var lblGuildName:Label;
      
      public var lblTreasureMapName:Label;
      
      public var lblRobedTimes:Label;
      
      public var lblResidueTime:Label;
      
      public var lblBelly:Label;
      
      public var lblPrestige:Label;
      
      public var beili:Label;
      
      public var sw:Label;
      
      public var qiangguangle:Label;
      
      public var lbldajiehuode:Label;
      
      public function CtrlRobTip()
      {
         super();
         var _loc1_:UISkin = UIManager.getUISkin("info_bg");
         _loc1_.width = 175;
         _loc1_.height = 215;
         addChild(_loc1_);
         var _loc2_:UISkin = UIManager.getUISkin("split_line2");
         _loc2_.x = 10;
         _loc2_.y = 37;
         _loc2_.width = 150;
         addChild(_loc2_);
         this.lblName = new Label("",TextFormatLib.format_0xFFB932_12px);
         this.lblName.x = 20;
         this.lblName.y = 12;
         addChild(this.lblName);
         this.lblLevel = new Label("",TextFormatLib.format_0xFFB932_12px);
         this.lblLevel.x = 100;
         this.lblLevel.y = 12;
         addChild(this.lblLevel);
         var _loc3_:Label = new Label(Globalization.getString("treasure.9"),TextFormatLib.format_0xFFB932_12px);
         _loc3_.x = 10;
         _loc3_.y = 48;
         addChild(_loc3_);
         this.lblGuildName = new Label("",TextFormatLib.format_0xFFFFFF_12px);
         this.lblGuildName.x = 80;
         this.lblGuildName.y = 48;
         addChild(this.lblGuildName);
         var _loc4_:Label = new Label(Globalization.getString("treasure.10"),TextFormatLib.format_0xFFB932_12px);
         _loc4_.x = 10;
         _loc4_.y = 71;
         addChild(_loc4_);
         this.lblTreasureMapName = new Label("",TextFormatLib.format_0xFFFFFF_12px);
         this.lblTreasureMapName.x = 80;
         this.lblTreasureMapName.y = 71;
         addChild(this.lblTreasureMapName);
         var _loc5_:Label = new Label(Globalization.getString("treasure.11"),TextFormatLib.format_0xFFB932_12px);
         _loc5_.x = 10;
         _loc5_.y = 94;
         addChild(_loc5_);
         this.lblRobedTimes = new Label("",TextFormatLib.format_0xFFFFFF_12px);
         this.lblRobedTimes.x = 80;
         this.lblRobedTimes.y = 94;
         addChild(this.lblRobedTimes);
         var _loc6_:Label = new Label(Globalization.getString("treasure.12"),TextFormatLib.format_0xFFB932_12px);
         _loc6_.x = 10;
         _loc6_.y = 117;
         addChild(_loc6_);
         this.lblResidueTime = new Label("",TextFormatLib.format_0xFFFFFF_12px);
         this.lblResidueTime.x = 80;
         this.lblResidueTime.y = 117;
         addChild(this.lblResidueTime);
         this.lbldajiehuode = new Label(Globalization.getString("treasure.6"),TextFormatLib.format_0xFFB932_12px);
         this.lbldajiehuode.x = 10;
         this.lbldajiehuode.y = 140;
         addChild(this.lbldajiehuode);
         this.lblBelly = new Label("",TextFormatLib.format_0x00FF00_12px_verdana,null,false);
         this.lblBelly.x = 80;
         this.lblBelly.y = 140;
         addChild(this.lblBelly);
         this.beili = new Label(Globalization.getString("treasure.13"),TextFormatLib.format_0x00FF00_12px);
         this.beili.x = 130;
         this.beili.y = 140;
         addChild(this.beili);
         this.lblPrestige = new Label("",TextFormatLib.format_0x00FF00_12px_verdana,null,false);
         this.lblPrestige.x = 80;
         this.lblPrestige.y = 158;
         addChild(this.lblPrestige);
         this.sw = new Label(Globalization.getString("treasure.14"),TextFormatLib.format_0x00FF00_12px);
         this.sw.x = 130;
         this.sw.y = 158;
         addChild(this.sw);
         var _loc7_:UISkin = UIManager.getUISkin("split_line2");
         _loc7_.x = 10;
         _loc7_.y = 180;
         _loc7_.width = 150;
         addChild(_loc7_);
         var _loc8_:Label = new Label(Globalization.mubiaodengjiyueshao,TextFormatLib.format_0xFFED89_12px);
         _loc8_.x = 10;
         _loc8_.y = 187;
         addChild(_loc8_);
         this.qiangguangle = new Label(Globalization.gaiwanjiayijingbeiqiangguangle,TextFormatLib.format_0xFFED89_12px);
         this.qiangguangle.x = 40;
         this.qiangguangle.y = 158;
         addChild(this.qiangguangle);
      }
   }
}

