package kitchen.mediator
{
   import flash.geom.Point;
   import game.data.MainData;
   import game.data.PirateMediator;
   import game.modules.speedCD.BoatKitchenCommand;
   import game.mvc.NoticeConst;
   import kitchen.command.KitchenCommand;
   import kitchen.event.DishEvent;
   import kitchen.proxy.KitchenProxy;
   import kitchen.view.KitchenWindow;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.control.PopUpCenter;
   import org.puremvc.as3.interfaces.INotification;
   import util.Globalization;
   
   public class KitchenMediator extends PirateMediator
   {
      
      public static const NAME:String = "KitchenMediator";
      
      private var _uiKitchenWindow:KitchenWindow;
      
      private var _isOut:Boolean;
      
      public function KitchenMediator(param1:Object = null)
      {
         this._uiKitchenWindow = param1 as KitchenWindow;
         this._uiKitchenWindow.showHander = this.showHandler;
         this._uiKitchenWindow.makeDishWin.addEventListener(DishEvent.NORMAL_COOK_DISH,this.makeDishHandler);
         this._uiKitchenWindow.makeDishWin.addEventListener(DishEvent.GOLD_COOK_DISH,this.goldMakeDishHandler);
         this._uiKitchenWindow.makeDishWin.addEventListener(DishEvent.MORE_GOLD_COOK_DISH,this.moreGoldMakeDishHandler);
         this._uiKitchenWindow.makeDishWin.addEventListener(DishEvent.SELL_DISH,this.saleDishHandler);
         this._uiKitchenWindow.addEventListener(DishEvent.CLEAR_COOL_TIME,this.clearCoolTimeHandler);
         this._uiKitchenWindow.addEventListener(DishEvent.COOL_TIME_COMPLETE,this.coolTimeCompleteHandler);
         this._uiKitchenWindow.addEventListener(DishEvent.SELL_DISH,this.saleDishHandler);
         super(NAME,this._uiKitchenWindow);
      }
      
      private function showHandler(param1:Object) : void
      {
         checkDataAvialable(this.onComplete);
      }
      
      private function onComplete() : void
      {
         this.setKitchenInfo();
      }
      
      override protected function dataSource() : Array
      {
         return [MainData.getInstance().userData,MainData.getInstance().shipData,MainData.getInstance().kitchenData];
      }
      
      private function makeDishHandler(param1:DishEvent) : void
      {
         var _loc3_:int = 0;
         var _loc2_:KitchenProxy = facade.retrieveProxy(KitchenProxy.NAME) as KitchenProxy;
         var _loc4_:int = param1.dishId;
         var _loc5_:Point = param1.dishPoint;
         var _loc6_:int = _loc2_.getDishCostById(_loc4_);
         var _loc7_:Number = Number(MainData.getInstance().userData.gold_num);
         var _loc8_:Number = Number(MainData.getInstance().userData.belly_num);
         if(_loc2_.coolTime > 0)
         {
            sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":Globalization.changfangzhizuolengque,
               "textFormat":TextFormatLib.format_0x00FF00_14px
            });
            return;
         }
         if(_loc8_ < _loc6_)
         {
            sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":Globalization.chufangbeilibuzu,
               "textFormat":TextFormatLib.format_0x00FF00_14px
            });
            return;
         }
         if(this._uiKitchenWindow.checkBoxed)
         {
            _loc3_ = 1;
            if(_loc7_ >= 1)
            {
               sendNotification(NoticeConst.CS_MAKE_DISH_INNER,[_loc4_,_loc3_,_loc5_]);
            }
            else
            {
               sendNotification(NoticeConst.POP_TEXT_TIPS,{
                  "text":Globalization.chufangbaojishibai,
                  "textFormat":TextFormatLib.format_0x00FF00_14px
               });
            }
         }
         else
         {
            _loc3_ = 0;
            sendNotification(NoticeConst.CS_MAKE_DISH_INNER,[_loc4_,_loc3_,_loc5_]);
         }
      }
      
      private function goldMakeDishHandler(param1:DishEvent) : void
      {
         var _loc6_:int = 0;
         var _loc2_:int = param1.dishId;
         var _loc3_:Point = param1.dishPoint;
         var _loc4_:Number = Number(MainData.getInstance().userData.gold_num);
         var _loc5_:KitchenProxy = facade.retrieveProxy(KitchenProxy.NAME) as KitchenProxy;
         var _loc7_:int = _loc5_.getGoldMakeNeedGold(_loc5_.goldMakeTimes);
         if(this._uiKitchenWindow.checkBoxed)
         {
            _loc6_ = 1;
            if(_loc4_ >= _loc7_ + 1)
            {
               sendNotification(NoticeConst.CS_GOLD_MAKE_DISH,[_loc2_,_loc6_,_loc3_]);
            }
            else
            {
               sendNotification(NoticeConst.POP_TEXT_TIPS,{
                  "text":Globalization.chufangbaojishibai,
                  "textFormat":TextFormatLib.format_0x00FF00_14px
               });
            }
         }
         else
         {
            _loc6_ = 0;
            if(_loc4_ >= _loc7_)
            {
               sendNotification(NoticeConst.CS_GOLD_MAKE_DISH,[_loc2_,_loc6_,_loc3_]);
            }
            else
            {
               sendNotification(NoticeConst.POP_TEXT_TIPS,{
                  "text":Globalization.chufangjibizhizuoshibai,
                  "textFormat":TextFormatLib.format_0x00FF00_14px
               });
            }
         }
      }
      
      private function moreGoldMakeDishHandler(param1:DishEvent) : void
      {
         var _loc6_:int = 0;
         var _loc2_:int = param1.dishId;
         var _loc3_:Point = param1.dishPoint;
         var _loc4_:Number = Number(MainData.getInstance().userData.gold_num);
         var _loc5_:KitchenProxy = facade.retrieveProxy(KitchenProxy.NAME) as KitchenProxy;
         var _loc7_:int = _loc5_.getMoreMakeNeedGold(_loc5_.getMoreGoldTimes());
         var _loc8_:int = _loc5_.getMoreGoldTimes();
         if(this._uiKitchenWindow.checkBoxed)
         {
            _loc6_ = 1;
            if(_loc4_ >= _loc7_ + _loc8_)
            {
               sendNotification(NoticeConst.CS_MORE_GOLD_MAKE_DISH,[_loc2_,_loc6_,_loc3_,_loc8_]);
            }
            else
            {
               sendNotification(NoticeConst.POP_TEXT_TIPS,{
                  "text":Globalization.chufangbaojishibai,
                  "textFormat":TextFormatLib.format_0x00FF00_14px
               });
            }
         }
         else
         {
            _loc6_ = 0;
            if(_loc4_ >= _loc7_)
            {
               sendNotification(NoticeConst.CS_MORE_GOLD_MAKE_DISH,[_loc2_,_loc6_,_loc3_,_loc8_]);
            }
            else
            {
               sendNotification(NoticeConst.POP_TEXT_TIPS,{
                  "text":Globalization.chufangjibizhizuoshibai,
                  "textFormat":TextFormatLib.format_0x00FF00_14px
               });
            }
         }
      }
      
      private function coolTimeCompleteHandler(param1:DishEvent) : void
      {
         var _loc2_:KitchenProxy = facade.retrieveProxy(KitchenProxy.NAME) as KitchenProxy;
         MainData.getInstance().kitchenData.changeCoolTime("ok");
         _loc2_.updateUserKitchenInfo();
         this._uiKitchenWindow.setUserKitchenInfo(_loc2_.userKitchenData);
      }
      
      private function clearCoolTimeHandler(param1:DishEvent) : void
      {
         var _loc2_:String = "cook";
         sendNotification(NoticeConst.CS_CDTIME_KITCHEN,_loc2_);
      }
      
      private function saleDishHandler(param1:DishEvent) : void
      {
         if(param1.target == this._uiKitchenWindow)
         {
            this._isOut = true;
         }
         else
         {
            this._isOut = false;
         }
         var _loc2_:int = param1.dishId;
         var _loc3_:Point = param1.dishPoint;
         sendNotification(NoticeConst.CS_SALE_DISH,[_loc2_,_loc3_]);
      }
      
      private function setKitchenInfo() : void
      {
         var _loc1_:KitchenProxy = facade.retrieveProxy(KitchenProxy.NAME) as KitchenProxy;
         _loc1_.updateUserKitchenInfo();
         this._uiKitchenWindow.setUserKitchenInfo(_loc1_.userKitchenData);
      }
      
      private function makeSuccessPrompt() : void
      {
         var _loc1_:KitchenProxy = facade.retrieveProxy(KitchenProxy.NAME) as KitchenProxy;
         var _loc2_:int = int(MainData.getInstance().kitchenData.kitchenLevel);
         if(_loc2_ == _loc1_.userCookLevel)
         {
            PopUpCenter.alertWin(Globalization.chufangzhizuotishi,null,null,true);
         }
      }
      
      override public function onRegister() : void
      {
         facade.registerProxy(new KitchenProxy());
         facade.registerCommand(NoticeConst.CS_MAKE_DISH_INNER,KitchenCommand);
         facade.registerCommand(NoticeConst.CS_GOLD_MAKE_DISH,KitchenCommand);
         facade.registerCommand(NoticeConst.CS_MORE_GOLD_MAKE_DISH,KitchenCommand);
         facade.registerCommand(NoticeConst.CS_CDTIME_KITCHEN,BoatKitchenCommand);
         facade.registerCommand(NoticeConst.CS_SALE_DISH,KitchenCommand);
      }
      
      override public function onRemove() : void
      {
         facade.removeProxy(KitchenProxy.NAME);
         facade.removeCommand(NoticeConst.CS_MAKE_DISH_INNER);
         facade.removeCommand(NoticeConst.CS_GOLD_MAKE_DISH);
         facade.removeCommand(NoticeConst.CS_MORE_GOLD_MAKE_DISH);
         facade.removeCommand(NoticeConst.CS_CDTIME_KITCHEN);
         facade.removeCommand(NoticeConst.CS_SALE_DISH);
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         var _loc2_:KitchenProxy = null;
         switch(param1.getName())
         {
            case NoticeConst.SC_MAKEDISH_INNER:
               _loc2_ = facade.retrieveProxy(KitchenProxy.NAME) as KitchenProxy;
               this._uiKitchenWindow.playEffect(this._uiKitchenWindow.makeSwf,this._isOut);
               this._uiKitchenWindow.setUserKitchenInfo(_loc2_.userKitchenData);
               this.makeSuccessPrompt();
               break;
            case NoticeConst.SC_GOLD_MAKEDISH:
            case NoticeConst.SC_MORE_GOLD_MAKEDISH:
               this._uiKitchenWindow.playEffect(this._uiKitchenWindow.makeSwf,this._isOut);
               this.setKitchenInfo();
               this.makeSuccessPrompt();
               break;
            case NoticeConst.SC_CDTIME_KITCHEN:
               this.setKitchenInfo();
               break;
            case NoticeConst.SC_SALE_DISH:
               this._uiKitchenWindow.playEffect(this._uiKitchenWindow.saleSwf,this._isOut);
               this.setKitchenInfo();
         }
      }
      
      override public function listNotificationInterests() : Array
      {
         return [NoticeConst.SC_MAKEDISH_INNER,NoticeConst.SC_GOLD_MAKEDISH,NoticeConst.SC_CDTIME_KITCHEN,NoticeConst.SC_SALE_DISH,NoticeConst.SC_MORE_GOLD_MAKEDISH];
      }
   }
}

