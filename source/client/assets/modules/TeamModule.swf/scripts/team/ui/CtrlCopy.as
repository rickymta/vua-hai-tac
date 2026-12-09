package team.ui
{
   import flash.display.Sprite;
   import game.manager.UIManager;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.container.Icon;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.label.Label;
   import util.Globalization;
   
   public class CtrlCopy extends Sprite
   {
      
      public var ctcArmyName:CtrlTitleContainer;
      
      public var ctcArmyLevel:CtrlTitleContainer;
      
      public var ico:Icon;
      
      public var roomId:int;
      
      public var lblCopyName:Label;
      
      public var text_bg_3:UISkin;
      
      public var residueTimesContainer:Sprite;
      
      private var residueCon:Sprite;
      
      private var totalCon:Sprite;
      
      public function CtrlCopy()
      {
         super();
         var _loc1_:UISkin = UIManager.getUISkin("group_bg");
         _loc1_.width = 215;
         _loc1_.height = 195;
         this.addChild(_loc1_);
         var _loc2_:UISkin = UIManager.getUISkin("icon_bg");
         _loc2_.width = 200;
         _loc2_.height = 110;
         _loc2_.x = _loc2_.y = 8;
         this.addChild(_loc2_);
         this.ico = new Icon();
         this.ico.x = this.ico.y = 10;
         this.ico.buttonMode = true;
         this.ico.useHandCursor = true;
         addChild(this.ico);
         this.text_bg_3 = UIManager.getUISkin("text_bg_3");
         this.text_bg_3.width = 205;
         this.text_bg_3.height = 19;
         this.text_bg_3.x = this.text_bg_3.y = 8;
         this.addChild(this.text_bg_3);
         this.text_bg_3.alpha = 0;
         this.lblCopyName = new Label("",TextFormatLib.format_0xFFB932_12px);
         this.lblCopyName.x = 16;
         this.lblCopyName.y = 12;
         addChild(this.lblCopyName);
         this.ctcArmyLevel = new CtrlTitleContainer(Globalization.getString("teamModule.21"),TextFormatLib.format_0x00FF00_12px_center_verdana);
         this.ctcArmyName = new CtrlTitleContainer(Globalization.getString("teamModule.20"),TextFormatLib.format_0xFFED89_12px_center);
         this.ctcArmyLevel.y = 120;
         this.ctcArmyName.y = 155;
         this.ctcArmyName.x = this.ctcArmyLevel.x = 4;
         addChild(this.ctcArmyLevel);
         addChild(this.ctcArmyName);
         this.residueTimesContainer = new Sprite();
         this.residueTimesContainer.x = 125;
         this.residueTimesContainer.y = 85;
         addChild(this.residueTimesContainer);
         this.residueCon = new Sprite();
         this.residueCon.x = 20;
         this.totalCon = new Sprite();
         this.residueTimesContainer.addChild(this.residueCon);
         var _loc3_:UISkin = UIManager.getUISkin("xg");
         _loc3_.x = _loc3_.width + 10;
         this.residueTimesContainer.addChild(_loc3_);
         this.totalCon.x = _loc3_.x + _loc3_.width - 8;
         this.residueTimesContainer.addChild(this.totalCon);
      }
      
      public function setResidueContent(param1:int) : void
      {
         if(this.residueCon.numChildren >= 1)
         {
            this.residueCon.removeChildAt(0);
         }
         if(param1 <= 0)
         {
            param1 = 0;
         }
         this.residueCon.addChild(UIManager.getUISkin("n" + param1));
      }
      
      public function setTotalContent(param1:int) : void
      {
         if(this.totalCon.numChildren >= 1)
         {
            this.totalCon.removeChildAt(0);
         }
         if(param1 <= 0)
         {
            param1 = 0;
         }
         this.totalCon.addChild(UIManager.getUISkin("n" + param1));
      }
   }
}

