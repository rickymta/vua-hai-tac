package display.warInfo
{
   import flash.events.TextEvent;
   import flash.text.StyleSheet;
   import game.mvc.AppFacade;
   import game.mvc.NoticeConst;
   import mmo.ui.control.ItemRender;
   import mmo.ui.control.label.Label;
   import modelOfTW.OneBattleHistoryOfTW;
   import util.Globalization;
   import util.HTMLForTextField;
   
   public class WarInfoListItem extends ItemRender
   {
      
      protected var label:Label;
      
      protected var zhanBao:Label;
      
      protected var msg:OneBattleHistoryOfTW;
      
      public function WarInfoListItem()
      {
         super();
         this.label = new Label("");
         this.addChild(this.label);
         this.zhanBao = new Label("");
         this.zhanBao.x = 256;
         this.addChild(this.zhanBao);
         var _loc1_:StyleSheet = new StyleSheet();
         _loc1_.setStyle("a:link",{
            "color":"#FF0000",
            "fontSize":"12"
         });
         _loc1_.setStyle("a:hover",{
            "color":"#FF6600",
            "fontSize":"12"
         });
         _loc1_.setStyle("a:visited",{
            "color":"#990000",
            "fontSize":"12"
         });
         _loc1_.setStyle("a:active ",{
            "color":"#000000",
            "fontSize":"12"
         });
         this.zhanBao.styleSheet = _loc1_;
      }
      
      override public function setData(param1:Object, param2:Array = null) : void
      {
         var _loc3_:OneBattleHistoryOfTW = param1.msg as OneBattleHistoryOfTW;
         var _loc4_:String = _loc3_.appraisal;
         var _loc5_:String = this.getAttackerDes(_loc3_.team1Name + " ");
         this.msg = _loc3_;
         _loc5_ += this.ActionDes();
         _loc5_ = _loc5_ + this.getDefenserDes(_loc3_.team2Name + " ");
         if(_loc4_.toLowerCase() == "f")
         {
            _loc4_ = Globalization.getString("battle.13");
            _loc5_ += this.getFailResultDes(_loc4_);
         }
         else if(_loc4_ == "e")
         {
            _loc4_ = Globalization.getString("battle.13");
            _loc5_ += this.getFailResultDes(_loc4_);
         }
         else
         {
            _loc4_ = Globalization.getString("teamwar.4");
            _loc5_ += this.getWinResultDes(_loc4_);
         }
         this.label.htmlText = _loc5_;
         var _loc6_:String = "";
         _loc6_ = HTMLForTextField.getHerfTag("[" + Globalization.getString("teamwar.5") + "]  ","event:playRecord");
         this.zhanBao.htmlText = _loc6_;
         this.zhanBao.addEventListener(TextEvent.LINK,this.onPlayRecord);
      }
      
      override public function dispose() : void
      {
         this.zhanBao && this.zhanBao.removeEventListener(TextEvent.LINK,this.onPlayRecord);
         super.dispose();
      }
      
      protected function onPlayRecord(param1:TextEvent) : void
      {
         param1.stopImmediatePropagation();
         if(param1.text == "playRecord")
         {
            if(this.msg)
            {
               AppFacade.instance.sendNotification(NoticeConst.PLAY_BATTLE_IN_NEWPAGE,this.msg.battleURLID);
            }
         }
      }
      
      protected function getAttackerDes(param1:String) : String
      {
         return HTMLForTextField.getFontTag(param1,16777215,12,"宋体");
      }
      
      protected function ActionDes() : String
      {
         return HTMLForTextField.getFontTag(Globalization.getString("battle.17"),16772489,12,"宋体");
      }
      
      protected function getDefenserDes(param1:String) : String
      {
         return HTMLForTextField.getFontTag(param1,16777215,12,"宋体");
      }
      
      protected function getWinResultDes(param1:String) : String
      {
         return HTMLForTextField.getFontTag(param1,65280,12,"宋体");
      }
      
      protected function getPaiMingLabelDes(param1:String) : String
      {
         return HTMLForTextField.getFontTag(param1,16772489,12,"宋体");
      }
      
      protected function getFailResultDes(param1:String) : String
      {
         return HTMLForTextField.getFontTag(param1,16711680,12,"宋体");
      }
      
      protected function getZhanBapoDes(param1:String) : String
      {
         return HTMLForTextField.getFontTag(param1,16759090,12,"宋体");
      }
   }
}

