package kitchen.view
{
   import flash.display.MovieClip;
   import flash.events.Event;
   import flash.events.MouseEvent;
   import flash.geom.Point;
   import game.data.MainData;
   import game.manager.AssetManager;
   import game.manager.UIManager;
   import game.mvc.AppFacade;
   import kitchen.event.DishEvent;
   import kitchen.kitchenData.DishData;
   import kitchen.kitchenData.UserKitchenData;
   import kitchen.mediator.KitchenMediator;
   import kitchen.view.component.DishListPanel;
   import kitchen.view.mc.KitchenUI;
   import mmo.Core;
   import mmo.ui.control.PopUpCenter;
   import mmo.ui.control.window.PopUpWindow;
   import mmo.ui.event.ButtonEvent;
   import mmo.utils.CountTimer;
   import mx.utils.StringUtil;
   import util.Globalization;
   
   public class KitchenWindow extends PopUpWindow
   {
      
      private var _kitchenUI:KitchenUI;
      
      private var _dishListPanel:DishListPanel;
      
      private var _coolTimer:CountTimer;
      
      public var makeSwf:MovieClip;
      
      public var saleSwf:MovieClip;
      
      private var _curDishPoint:Point = new Point();
      
      private var _makeData:Object = {};
      
      public var makeDishWin:MakeDishWindow;
      
      private var _selDishId:int;
      
      public function KitchenWindow()
      {
         super(720,510);
         this.isLive = false;
         this.setTitleImageData(UIManager.getUISkin("title_kitchen").bitmapData);
         this._kitchenUI = new KitchenUI();
         pane.addChild(this._kitchenUI);
         this._dishListPanel = new DishListPanel();
         this._dishListPanel.x = 5;
         this._dishListPanel.y = 55;
         this._kitchenUI.addChild(this._dishListPanel);
         this.initKitchen();
         AppFacade.instance.registerMediator(new KitchenMediator(this));
      }
      
      private function initKitchen() : void
      {
         this.makeDishWin = new MakeDishWindow();
         this.makeDishWin.addEventListener(MakeDishWindow.CHECK_BOX_UPDATE,this.onCheckBoxUpdate);
         this._kitchenUI.checkBox.addEventListener(ButtonEvent.Button_Update,this.onOutCheckBoxEvent);
         this._coolTimer = new CountTimer();
         this._dishListPanel.addEventListener(DishEvent.COOK,this.dishEventHandler);
         this._dishListPanel.addEventListener(DishEvent.SELL_DISH,this.dishEventHandler);
         this.makeSwf = AssetManager.getMc("MakeDishMc");
         this.makeSwf.stop();
         this.makeSwf.visible = false;
         this.saleSwf = AssetManager.getMc("SaleDish");
         this.saleSwf.stop();
         this.saleSwf.visible = false;
      }
      
      private function onOutCheckBoxEvent(param1:Event) : void
      {
         MainData.getInstance().kitchenData.isCrit = this._kitchenUI.checkBox.isCheck;
      }
      
      private function onCheckBoxUpdate(param1:Event) : void
      {
         this._kitchenUI.checkBox.isCheck = this.makeDishWin.criticalCheck.isCheck;
         MainData.getInstance().kitchenData.isCrit = this.makeDishWin.criticalCheck.isCheck;
      }
      
      private function resetEffect(param1:MovieClip) : void
      {
         param1.visible = false;
         param1.gotoAndStop(1);
         param1.removeEventListener(Event.ENTER_FRAME,this.playComplete);
      }
      
      public function playEffect(param1:MovieClip, param2:Boolean) : void
      {
         Core.topView.addChild(param1);
         param1.visible = true;
         param1.gotoAndPlay(1);
         var _loc3_:Number = Core.stgW - param1.width >> 1;
         var _loc4_:Number = Core.stgH - param1.height >> 1;
         if(param1 == this.saleSwf)
         {
            if(param2)
            {
               param1.x = this._curDishPoint.x + 60;
               param1.y = this._curDishPoint.y;
            }
            else
            {
               param1.x = _loc3_ + 60;
               param1.y = _loc4_;
            }
         }
         else
         {
            param1.x = _loc3_;
            param1.y = _loc4_;
         }
         param1.addEventListener(Event.ENTER_FRAME,this.playComplete);
      }
      
      private function playComplete(param1:Event) : void
      {
         var _loc2_:MovieClip = param1.target as MovieClip;
         if(_loc2_.currentFrame == _loc2_.totalFrames)
         {
            this.resetEffect(_loc2_);
            Core.topView && Core.topView.removeChild(_loc2_);
         }
      }
      
      private function getDishInfoById(param1:int) : DishData
      {
         var _loc2_:DishData = null;
         for each(_loc2_ in this._makeData.dishListData)
         {
            if(_loc2_.dishId == param1)
            {
               return _loc2_;
            }
         }
         return null;
      }
      
      public function setUserKitchenInfo(param1:UserKitchenData) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:int = 0;
         if(param1 != null)
         {
            this._kitchenUI.setExp(int(param1.curSkilledValue),int(param1.skilledTotal));
            this._kitchenUI.setKitchenInfo(param1.userCookLevel.toString(),param1.surplusTimes.toString(),StringUtil.substitute(Globalization.zhizuohuafeijinbi,param1.criticalNeedGold.toString()),StringUtil.substitute(Globalization.zhizuohuafeijinbi,param1.onceMakeNeedGold.toString()),param1.isCrit);
            if(param1.coolTime > 0)
            {
               this._coolTimer.start(param1.coolTime);
               this._kitchenUI.btn_cd.addEventListener(MouseEvent.CLICK,this.clearCdTimeHandler);
               this._coolTimer.addEventListener(CountTimer.EVENT_TIMER,this.cdCountTimeHandler);
               this._coolTimer.addEventListener(CountTimer.EVENT_TIMERCOMPLETE,this.coolTimeCompleteHandler);
            }
            else
            {
               this._kitchenUI.setCoolTime(Globalization.dangqiankezhizuo,false);
               this._coolTimer.stop();
               this._coolTimer.removeEventListener(CountTimer.EVENT_TIMER,this.cdCountTimeHandler);
               this._coolTimer.removeEventListener(CountTimer.EVENT_TIMERCOMPLETE,this.coolTimeCompleteHandler);
            }
            _loc2_ = param1.surplusTimes > 0 && param1.coolTime <= 0 ? true : false;
            _loc3_ = param1.surGoldCookTimes;
            this._dishListPanel.setDishList(param1.dishListData,param1.userCookLevel,_loc2_,_loc3_,param1.isCookAll);
            this._makeData.dishListData = param1.dishListData;
            this._makeData.criticalGold = param1.criticalNeedGold;
            this._makeData.goldOnce = param1.onceMakeNeedGold;
            this._makeData.moreGold = param1.moreMakeNeedGold;
            this._makeData.moreGoldTimes = param1.moreGoldTimes;
            this._makeData.surGoldTimes = param1.surGoldCookTimes;
            this._makeData.surNormalTimes = param1.surplusTimes;
            this._makeData.dishData = this.getDishInfoById(this._selDishId);
            this._makeData.isCheck = this._kitchenUI.checkBox.isCheck;
            this.makeDishWin.setDishInfo(this._makeData);
         }
      }
      
      private function dishEventHandler(param1:DishEvent) : void
      {
         var _loc2_:String = param1.type;
         var _loc3_:int = param1.dishId;
         this._curDishPoint.x = param1.dishPoint.x + int(222 - this.makeSwf.width >> 1);
         this._curDishPoint.y = param1.dishPoint.y + 80;
         switch(_loc2_)
         {
            case DishEvent.COOK:
               this.resetEffect(this.makeSwf);
               if(PopUpCenter.containsWin(MakeDishWindow.WIN_NAME))
               {
                  PopUpCenter.removePopUp(MakeDishWindow.WIN_NAME);
               }
               else
               {
                  PopUpCenter.addPopUp(MakeDishWindow.WIN_NAME,this.makeDishWin,true,true);
               }
               this._selDishId = _loc3_;
               this._makeData.dishData = this.getDishInfoById(_loc3_);
               this._makeData.isCheck = this._kitchenUI.checkBox.isCheck;
               this.makeDishWin.setDishInfo(this._makeData);
               break;
            case DishEvent.GOLD_COOK_DISH:
               this.resetEffect(this.makeSwf);
               this.dispatchEvent(new DishEvent(DishEvent.GOLD_COOK_DISH,_loc3_,this._curDishPoint));
               break;
            case DishEvent.SELL_DISH:
               this.resetEffect(this.saleSwf);
               this.dispatchEvent(new DishEvent(DishEvent.SELL_DISH,_loc3_,this._curDishPoint));
         }
      }
      
      private function cdCountTimeHandler(param1:Event) : void
      {
         this._kitchenUI.setCoolTime(this._coolTimer.nextTimeFormat,true);
      }
      
      private function coolTimeCompleteHandler(param1:Event) : void
      {
         this._kitchenUI.setCoolTime("",false);
         this.dispatchEvent(new DishEvent(DishEvent.COOL_TIME_COMPLETE,0,this._curDishPoint));
      }
      
      private function clearCdTimeHandler(param1:MouseEvent) : void
      {
         this.dispatchEvent(new DishEvent(DishEvent.CLEAR_COOL_TIME,0,this._curDishPoint));
      }
      
      public function get checkBoxed() : Boolean
      {
         return this._kitchenUI.checkBox.isCheck;
      }
      
      override public function close() : void
      {
         this.makeDishWin.close();
         super.close();
      }
      
      override public function dispose() : void
      {
         super.dispose();
         AppFacade.instance.removeMediator(KitchenMediator.NAME);
      }
   }
}

