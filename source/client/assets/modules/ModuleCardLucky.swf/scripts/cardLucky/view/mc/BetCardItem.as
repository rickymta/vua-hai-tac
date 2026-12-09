package cardLucky.view.mc
{
   import cardLucky.manager.CardLuckyManager;
   import cardLucky.view.BetWindow;
   import flash.display.Bitmap;
   import flash.events.MouseEvent;
   import game.mvc.AppFacade;
   import game.mvc.NoticeConst;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.control.PopUpCenter;
   import mx.utils.StringUtil;
   import util.Globalization;
   
   public class BetCardItem extends BetCardBase
   {
      
      private var _isAssemFull:Boolean;
      
      private var _nextAssemIndex:int;
      
      public function BetCardItem()
      {
         super();
         betButton.text = Globalization.getString("cardLucky.16");
      }
      
      override protected function createCardIcon() : void
      {
         var _loc2_:DragIcon = null;
         var _loc1_:int = 0;
         while(_loc1_ < CARD_SEL_NUM_MAX)
         {
            _loc2_ = new DragIcon();
            _loc2_.x = 50 + _loc1_ * 60;
            _loc2_.y = 6;
            _loc2_.enableMouseOver(true);
            _loc2_.setData(null,true,true);
            _loc2_.dealDropFun = this.dealDropHandler;
            this.addChild(_loc2_);
            cardIconArr.push(_loc2_);
            _loc1_++;
         }
      }
      
      private function dealDropHandler(param1:DragIcon, param2:DragIcon) : void
      {
         var _loc9_:DragIcon = null;
         var _loc3_:int = cardIconArr.indexOf(param1);
         var _loc4_:int = cardIconArr.indexOf(param2);
         var _loc5_:int = param1.id;
         var _loc6_:Object = param1.getData() ? (param1.getData() as Bitmap).bitmapData.clone() : null;
         var _loc7_:int = param2.id;
         var _loc8_:Object = param2.getData() ? (param2.getData() as Bitmap).bitmapData.clone() : null;
         if(_loc3_ != -1 && _loc4_ != -1)
         {
            this.swapIcon(param1,_loc7_,_loc8_);
            this.swapIcon(param2,_loc5_,_loc6_);
            return;
         }
         for each(_loc9_ in cardIconArr)
         {
            if(_loc9_.id == param1.id)
            {
               AppFacade.instance.sendNotification(NoticeConst.POP_TEXT_TIPS,{
                  "text":Globalization.getString("cardLucky.19"),
                  "textFormat":TextFormatLib.format_0xFF0000_14px
               });
               return;
            }
         }
         param2.id = param1.id;
         param2.setData(param1.clone(),true,true);
      }
      
      override protected function onBetClickHandler(param1:MouseEvent) : void
      {
         var _loc2_:DragIcon = null;
         var _loc3_:BetWindow = null;
         var _loc4_:Array = null;
         if(CardLuckyManager.getCurState() != CardLuckyManager.BETTING_STATE)
         {
            AppFacade.instance.sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":Globalization.getString("cardLucky.31"),
               "textFormat":TextFormatLib.format_0xFF0000_14px
            });
            return;
         }
         for each(_loc2_ in cardIconArr)
         {
            if(_loc2_.id == 0)
            {
               AppFacade.instance.sendNotification(NoticeConst.POP_TEXT_TIPS,{
                  "text":StringUtil.substitute(Globalization.getString("cardLucky.20"),CARD_SEL_NUM_MAX),
                  "textFormat":TextFormatLib.format_0xFF0000_14px
               });
               return;
            }
         }
         if(this._isAssemFull)
         {
            AppFacade.instance.sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":Globalization.getString("cardLucky.25"),
               "textFormat":TextFormatLib.format_0xFF0000_14px
            });
            return;
         }
         if(PopUpCenter.containsWin(BetWindow.NAME))
         {
            PopUpCenter.removePopUp(BetWindow.NAME);
         }
         else
         {
            _loc3_ = new BetWindow();
            _loc3_.assemId = this._nextAssemIndex;
            _loc4_ = [];
            for each(_loc2_ in cardIconArr)
            {
               _loc4_.push(_loc2_.id);
            }
            _loc3_.showBetCardData(_loc4_);
            PopUpCenter.addPopUp(BetWindow.NAME,_loc3_,true,true);
         }
      }
      
      override public function clearCard() : void
      {
         var _loc2_:DragIcon = null;
         var _loc1_:int = 0;
         while(_loc1_ < CARD_SEL_NUM_MAX)
         {
            _loc2_ = cardIconArr[_loc1_];
            _loc2_.id = 0;
            _loc2_.clear();
            _loc1_++;
         }
         this.nextAssemIndex = 1;
         this.isAssemFull = false;
      }
      
      public function set isAssemFull(param1:Boolean) : void
      {
         this._isAssemFull = param1;
      }
      
      public function set nextAssemIndex(param1:int) : void
      {
         this._nextAssemIndex = param1;
      }
      
      private function swapIcon(param1:DragIcon, param2:int, param3:Object) : void
      {
         param1.id = param2;
         if(param2 <= 0)
         {
            param1.setData(null,true,true);
         }
         else
         {
            param1.setData(param3,true,true);
         }
      }
   }
}

