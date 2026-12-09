package servicechallengeworship.util
{
   import flash.display.Sprite;
   import flash.events.MouseEvent;
   import game.manager.UIManager;
   import game.mvc.AppFacade;
   import game.mvc.NoticeConst;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.UISprite;
   import mmo.ui.control.button.Button;
   import mmo.ui.control.label.Label;
   import util.Globalization;
   
   public class ChampLookComp extends UISprite
   {
      
      private var fightBtn:Button;
      
      private var lookFormationBtn:Button;
      
      public var curDayLb:Label;
      
      public var curPropLb:Label;
      
      public var dayNumLb:Label;
      
      public var bodySp:Sprite;
      
      private var title1:Sprite;
      
      public var nameUic1:Label;
      
      public var nameUic2:Label;
      
      private var curX:int = 180;
      
      private var curY:int = 105;
      
      public var isFightWin:Boolean = false;
      
      public var curFightDay:int;
      
      public var fightforceLb:Label;
      
      public function ChampLookComp()
      {
         super();
         this.bodySp = new Sprite();
         addChild(this.bodySp);
         var _loc1_:UISkin = UIManager.getUISkin("text_bg_12");
         _loc1_.x = 150;
         _loc1_.y = 365;
         addChild(_loc1_);
         this.fightforceLb = new Label("",TextFormatLib.goldBig_14px);
         this.fightforceLb.x = _loc1_.x + 50;
         this.fightforceLb.y = _loc1_.y;
         addChild(this.fightforceLb);
         var _loc2_:UISkin = UIManager.getUISkin("ServiceChallengeIcon1");
         _loc2_.x = this.curX;
         _loc2_.y = this.curY;
         addChild(_loc2_);
         var _loc3_:UISkin = UIManager.getUISkin("ServiceChallengeIcon2");
         addChild(_loc3_);
         _loc3_.x = 26 + this.curX;
         _loc3_.y = -46 + this.curY;
         var _loc4_:UISkin = UIManager.getUISkin("ServiceChallengeWorshipChampionIcon");
         addChild(_loc4_);
         _loc4_.x = 17 + this.curX;
         _loc4_.y = 6 + this.curY;
         this.nameUic1 = new Label("",TextFormatLib.format_verdana_0xffed89_12px);
         this.nameUic1.x = 30 + this.curX;
         this.nameUic1.y = 30 + this.curY;
         this.nameUic1.autoSize = "center";
         this.nameUic1.width = 70;
         addChild(this.nameUic1);
         this.nameUic2 = new Label("",TextFormatLib.format_verdana_0xffed89_12px);
         this.nameUic2.x = 30 + this.curX;
         this.nameUic2.y = this.nameUic1.y + 20;
         this.nameUic2.width = 70;
         this.nameUic2.autoSize = "center";
         addChild(this.nameUic2);
         this.curDayLb = new Label("",TextFormatLib.format_0xffed89_12px);
         this.curDayLb.x = 70;
         this.curDayLb.y = 415;
         addChild(this.curDayLb);
         this.curPropLb = new Label("",TextFormatLib.format_0xffed89_12px);
         this.curPropLb.x = 285;
         this.curPropLb.y = this.curDayLb.y;
         addChild(this.curPropLb);
         this.dayNumLb = new Label("",TextFormatLib.format_0xffed89_12px);
         this.dayNumLb.x = this.curDayLb.x;
         this.dayNumLb.y = this.curPropLb.y + 23;
         addChild(this.dayNumLb);
         var _loc5_:Label = new Label(Globalization.getString("peeknessFight.29"),TextFormatLib.format_0x00FF00_12px);
         _loc5_.x = 15;
         _loc5_.y = 311;
         addChild(_loc5_);
         var _loc6_:Label = new Label(Globalization.getString("peeknessFight.30"),TextFormatLib.format_0x00FF00_12px);
         _loc6_.x = 15;
         _loc6_.y = _loc5_.y + 20;
         addChild(_loc6_);
         var _loc7_:Label = new Label(Globalization.getString("peeknessFight.34"),TextFormatLib.format_0x00FF00_12px);
         _loc7_.width = 140;
         _loc7_.wordWrap = true;
         _loc7_.multiline = true;
         _loc7_.x = 340;
         _loc7_.y = _loc5_.y;
         addChild(_loc7_);
         this.fightBtn = new Button(Globalization.getString("battle.12"),TextFormatLib.format_0xffed89_12px,80);
         this.fightBtn.x = 100;
         this.fightBtn.y = 465;
         addChild(this.fightBtn);
         this.lookFormationBtn = new Button(Globalization.getString("peeknessFight.13"),TextFormatLib.format_0xffed89_12px,80);
         this.lookFormationBtn.x = 320;
         this.lookFormationBtn.y = this.fightBtn.y;
         addChild(this.lookFormationBtn);
         this.fightBtn.addEventListener(MouseEvent.CLICK,this.fightHandler);
         this.lookFormationBtn.addEventListener(MouseEvent.CLICK,this.formationHandler);
      }
      
      private function fightHandler(param1:MouseEvent) : void
      {
         if(this.isFightWin)
         {
            AppFacade.instance.sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":Globalization.getString("peeknessFight.14"),
               "textFormat":TextFormatLib.format_0xFF0000_12px
            });
            return;
         }
         if(this.curFightDay <= 0)
         {
            AppFacade.instance.sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":Globalization.getString("peeknessFight.23"),
               "textFormat":TextFormatLib.format_0xFF0000_12px
            });
            return;
         }
         AppFacade.instance.sendNotification(NoticeConst.CS_FIGHT_GETCHAMPINFO);
      }
      
      private function formationHandler(param1:MouseEvent) : void
      {
         if(this.curFightDay <= 0)
         {
            AppFacade.instance.sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":Globalization.getString("peeknessFight.28"),
               "textFormat":TextFormatLib.format_0xFF0000_12px
            });
            return;
         }
         AppFacade.instance.sendNotification(NoticeConst.CS_GET_FIGHT_CHAMPINFO,true);
      }
   }
}

