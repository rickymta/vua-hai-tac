package servicechallengeworship.util
{
   import flash.events.MouseEvent;
   import game.data.MainData;
   import game.manager.UIManager;
   import game.manager.XmlManager;
   import game.mvc.AppFacade;
   import game.mvc.NoticeConst;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.UISprite;
   import mmo.ui.control.button.Button;
   import mmo.ui.control.label.Label;
   import mmo.ui.control.scrollPane.ScrollPane;
   import util.Globalization;
   
   public class AwardLookComp extends UISprite
   {
      
      private var compBg:UISkin;
      
      private var prizePane:ScrollPane;
      
      private var rankLb:Label;
      
      private var awardLb:Label;
      
      public var confirmBtn:Button;
      
      public var dayWinNum:int;
      
      private var getPrizeAwardId:int;
      
      public function AwardLookComp(param1:int)
      {
         var _loc6_:String = null;
         var _loc7_:Array = null;
         var _loc8_:ChampPrizeItem = null;
         var _loc9_:int = 0;
         super();
         this.dayWinNum = param1;
         this.compBg = UIManager.getUISkin("group_bg");
         this.compBg.width = 390;
         this.compBg.height = 335;
         this.compBg.x = 8;
         this.compBg.y = 30;
         this.rankLb = new Label(Globalization.getString("peeknessFight.21"),TextFormatLib.format_0xebce82_12px);
         this.rankLb.x = this.compBg.x + 45;
         this.rankLb.y = this.compBg.y + 27;
         addChild(this.rankLb);
         this.awardLb = new Label(Globalization.getString("wantedModule.18"),TextFormatLib.format_0xebce82_12px);
         this.awardLb.x = this.compBg.x + 220;
         this.awardLb.y = this.compBg.y + 27;
         addChild(this.awardLb);
         var _loc2_:UISprite = new UISprite();
         this.prizePane = new ScrollPane(390 + 85,290 + 95);
         this.prizePane.x = 5;
         this.prizePane.y = 76;
         this.prizePane.addToPane(_loc2_);
         addChild(this.prizePane);
         this.confirmBtn = new Button(Globalization.getString("Gl.77"),TextFormatLib.format_0xffb932_12px,70,UIManager.getMultiUISkin("button_big"));
         this.confirmBtn.x = 215;
         this.confirmBtn.y = 485;
         addChild(this.confirmBtn);
         this.confirmBtn.addEventListener(MouseEvent.CLICK,this.confirmHandler);
         var _loc3_:Array = String(XmlManager.conquest_challengeXml.children()[0].attribute("rewardsDay")).split(",");
         var _loc4_:int = int(_loc3_.length);
         var _loc5_:int = 0;
         while(_loc5_ < _loc4_)
         {
            _loc6_ = String(_loc3_[_loc5_]);
            _loc7_ = _loc6_.split("|");
            _loc8_ = new ChampPrizeItem();
            _loc9_ = _loc5_ + 1;
            _loc8_.setPrize(int(_loc7_[2]),6 - _loc5_ + 1,int(_loc7_[0]),int(_loc7_[1]));
            if(_loc5_ == _loc4_ - 1)
            {
               if(this.dayWinNum > int(_loc7_[1]))
               {
                  this.dayWinNum = int(_loc7_[1]);
               }
            }
            if(this.dayWinNum >= int(_loc7_[0]) && this.dayWinNum <= int(_loc7_[1]))
            {
               this.getPrizeAwardId = int(_loc7_[2]);
               _loc8_.lightBg.visible = true;
            }
            _loc8_.x = 10;
            _loc8_.y = _loc5_ * 90 + 5;
            _loc2_.addChild(_loc8_);
            _loc5_++;
         }
         this.prizePane.updateUI();
      }
      
      private function confirmHandler(param1:MouseEvent) : void
      {
         var prizeId:int;
         var prizeXml:XML;
         var userGrid:int = 0;
         var getItemArr:Array = null;
         var e:MouseEvent = param1;
         if(this.getPrizeAwardId == 0)
         {
            AppFacade.instance.sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":Globalization.getString("hireHero.16"),
               "textFormat":TextFormatLib.format_0xFF0000_14px
            });
            return;
         }
         prizeId = this.getPrizeAwardId;
         prizeXml = XmlManager.getXml("leitai_jiangli").children().(@ID == prizeId)[0];
         userGrid = int(MainData.getInstance().bagData.userBag.getLastGridsNum());
         if(prizeXml.@reward_items != "")
         {
            getItemArr = prizeXml.@reward_items.split(",");
            if(userGrid < getItemArr.length)
            {
               AppFacade.instance.sendNotification(NoticeConst.POP_TEXT_TIPS,{
                  "text":Globalization.getString("valueBook.2"),
                  "textFormat":TextFormatLib.format_0xFF0000_14px
               });
               return;
            }
            AppFacade.instance.sendNotification(NoticeConst.CS_TOGETFIGHTCHAMP_AWARD,this.getPrizeAwardId);
         }
         else
         {
            AppFacade.instance.sendNotification(NoticeConst.CS_TOGETFIGHTCHAMP_AWARD,this.getPrizeAwardId);
         }
      }
   }
}

