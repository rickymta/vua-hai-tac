package treasure.ui
{
   import game.manager.UIManager;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.UISprite;
   import mmo.ui.control.label.Label;
   import mmo.ui.control.slot.Slot;
   import mmo.utils.AutoLoadBmp;
   import util.Globalization;
   
   public class BlackBoatRobTip extends UISprite
   {
      
      public var head:AutoLoadBmp;
      
      public var lblName:Label;
      
      public var lblRobedTimes:Label;
      
      public var lblResidueTime:Label;
      
      public var lblBelly:Label;
      
      public var lblPrestige:Label;
      
      public var failBelly:Label;
      
      public var failPre:Label;
      
      public var goods1:Slot;
      
      public var goods2:Slot;
      
      public var goods3:Slot;
      
      public var split_line3:UISkin;
      
      public var qiangguangle:Label;
      
      public var lbldajiehuode:Label;
      
      public var robFail:Label;
      
      public var info_bg:UISkin;
      
      public function BlackBoatRobTip()
      {
         super();
         this.info_bg = UIManager.getUISkin("info_bg");
         this.info_bg.width = 175;
         this.info_bg.height = 300;
         addChild(this.info_bg);
         var _loc1_:int = 11002;
         this.head = new AutoLoadBmp();
         this.head.x = 60;
         this.head.y = 5;
         addChild(this.head);
         this.lblName = new Label("",TextFormatLib.format_0xFFB932_12px);
         this.lblName.x = 60;
         this.lblName.y = 55;
         addChild(this.lblName);
         var _loc2_:UISkin = UIManager.getUISkin("split_line2");
         _loc2_.x = 10;
         _loc2_.y = this.lblName.y + 20;
         _loc2_.width = 150;
         addChild(_loc2_);
         var _loc3_:Label = new Label(Globalization.getString("npcboat.1"),TextFormatLib.format_0xFFB932_12px);
         _loc3_.x = 10;
         _loc3_.y = _loc2_.y + 5;
         addChild(_loc3_);
         this.lblRobedTimes = new Label("",TextFormatLib.format_0xFFFFFF_12px);
         this.lblRobedTimes.x = 90;
         this.lblRobedTimes.y = _loc3_.y;
         addChild(this.lblRobedTimes);
         var _loc4_:Label = new Label(Globalization.getString("npcboat.2"),TextFormatLib.format_0xFFB932_12px);
         _loc4_.x = 10;
         _loc4_.y = this.lblRobedTimes.y + 18;
         addChild(_loc4_);
         this.lblResidueTime = new Label("",TextFormatLib.format_0xFFFFFF_12px);
         this.lblResidueTime.x = 90;
         this.lblResidueTime.y = _loc4_.y;
         addChild(this.lblResidueTime);
         this.lbldajiehuode = new Label(Globalization.getString("treasureBlackNPC.2"),TextFormatLib.format_0xFFB932_12px);
         this.lbldajiehuode.x = 10;
         this.lbldajiehuode.y = _loc4_.y + 18;
         addChild(this.lbldajiehuode);
         this.lblBelly = new Label("",TextFormatLib.format_0x00FF00_12px_verdana,null,false);
         this.lblBelly.x = 10;
         this.lblBelly.width = 160;
         this.lblBelly.wordWrap = true;
         this.lblBelly.multiline = true;
         this.lblBelly.y = this.lbldajiehuode.y + 18;
         addChild(this.lblBelly);
         this.split_line3 = UIManager.getUISkin("split_line2");
         this.split_line3.x = 10;
         this.split_line3.y = this.lbldajiehuode.y + 18 + 33;
         this.split_line3.width = 150;
         addChild(this.split_line3);
         this.robFail = new Label(Globalization.getString("treasureBlackNPC.3"),TextFormatLib.format_0xFFB932_12px);
         this.robFail.x = this.lbldajiehuode.x;
         this.robFail.y = this.split_line3.y + 5;
         addChild(this.robFail);
         this.failBelly = new Label("",TextFormatLib.format_0x00FF00_12px_verdana,null,false);
         this.failBelly.x = 10;
         this.failBelly.width = 160;
         this.failBelly.wordWrap = true;
         this.failBelly.multiline = true;
         this.failBelly.y = this.robFail.y + 17;
         addChild(this.failBelly);
         this.qiangguangle = new Label(Globalization.getString("treasureNPC.2"),TextFormatLib.format_0xFFED89_12px);
         this.qiangguangle.x = 33;
         this.qiangguangle.y = _loc4_.y + 18;
         addChild(this.qiangguangle);
         this.qiangguangle.visible = false;
      }
   }
}

