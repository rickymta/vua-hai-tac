package bloodwar.mediator
{
   import bloodwar.proxy.BloodWarProxy;
   import bloodwar.view.BloodWarSussceWindow;
   import flash.events.MouseEvent;
   import flash.geom.Point;
   import game.data.MainData;
   import game.data.PirateMediator;
   import game.mvc.NoticeConst;
   import mmo.Core;
   import mmo.ui.control.PopUpCenter;
   import mx.utils.StringUtil;
   import org.puremvc.as3.interfaces.INotification;
   import util.Globalization;
   
   public class BloodWarSuccessMediator extends PirateMediator
   {
      
      public static var NAME:String = "BloodWarSuccessMediator";
      
      private var _ui:BloodWarSussceWindow;
      
      private var price:Object;
      
      public function BloodWarSuccessMediator(param1:String = null, param2:Object = null)
      {
         super(NAME,param2);
         this._ui = param2 as BloodWarSussceWindow;
         this._ui.showHander = this.showHander;
         this._ui.takeBtn.addEventListener(MouseEvent.CLICK,this.onTakeBtn);
         this._ui.giveupBtn.addEventListener(MouseEvent.CLICK,this.onGiveupBtn);
         this._ui.buyTakeBtn.addEventListener(MouseEvent.CLICK,this.onBuyTakeBtn);
      }
      
      protected function onBuyTakeBtn(param1:MouseEvent) : void
      {
         var msg:String;
         var proxy:BloodWarProxy = null;
         var event:MouseEvent = param1;
         proxy = this.facade.retrieveProxy(BloodWarProxy.NAME) as BloodWarProxy;
         if(proxy.couldBuyTakeCount == 0)
         {
            return;
         }
         if(MainData.getInstance().userData.gold_num < this.price)
         {
            sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":Globalization.getString("bloodwar.74"),
               "point":new Point((Core.stgW >> 1) - 40,Core.stgH >> 1)
            });
            return;
         }
         msg = StringUtil.substitute(Globalization.getString("bloodwar.73"),this.price);
         PopUpCenter.confirmWin(msg,function():void
         {
            proxy.windowMustOpen = false;
            sendNotification(NoticeConst.CS_BLOOD_BUT_TAKE_COUNT,price);
         },null,0,true);
      }
      
      protected function onGiveupBtn(param1:MouseEvent) : void
      {
         sendNotification(NoticeConst.CLOSE_BLOOD_WAR);
      }
      
      protected function onTakeBtn(param1:MouseEvent) : void
      {
         var _loc2_:BloodWarProxy = this.facade.retrieveProxy(BloodWarProxy.NAME) as BloodWarProxy;
         if(_loc2_.takeCount == 0)
         {
            sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":Globalization.getString("bloodwar.78"),
               "point":new Point((Core.stgW >> 1) - 40,Core.stgH >> 1)
            });
            return;
         }
         this._ui.mouseChildren = this._ui.mouseEnabled = false;
         sendNotification(NoticeConst.CS_BLOOD_WAR_TAKE_STAR,this._ui.localToGlobal(new Point(this._ui.mouseX,this._ui.mouseY)));
      }
      
      private function showHander(param1:Object = null) : void
      {
         var _loc3_:Array = null;
         var _loc4_:int = 0;
         var _loc2_:BloodWarProxy = this.facade.retrieveProxy(BloodWarProxy.NAME) as BloodWarProxy;
         _loc2_.windowMustOpen = true;
         _loc2_.takeing = true;
         this._ui.levelLabel.htmlText = StringUtil.substitute(Globalization.getString("bloodwar.33"),_loc2_.finish ? _loc2_.lastLevel() : _loc2_.currentLevel - 1);
         this._ui.totalLabel.htmlText = StringUtil.substitute(Globalization.getString("bloodwar.34"),_loc2_.currentStar);
         this._ui.remainTakeCount.text = StringUtil.substitute(Globalization.getString("bloodwar.52"),_loc2_.takeCount);
         if(_loc2_.couldBuyTakeCount <= 0)
         {
            this._ui.remainBuyTakeCount.text = Globalization.getString("bloodwar.54");
            this._ui.buyTakeBtn.visible = this._ui.remainBuyTakeCount.visible = false;
         }
         else
         {
            _loc3_ = _loc2_.conf.@buyReceivePrices.toString().split("|");
            _loc4_ = _loc3_.length - _loc2_.couldBuyTakeCount;
            this.price = _loc3_[_loc4_];
            this._ui.remainBuyTakeCount.text = StringUtil.substitute(Globalization.getString("bloodwar.53"),_loc3_[_loc4_],_loc2_.couldBuyTakeCount);
         }
      }
      
      override public function listNotificationInterests() : Array
      {
         return [NoticeConst.RE_BLOOD_BUT_TAKE_COUNT];
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         var _loc2_:BloodWarProxy = this.facade.retrieveProxy(BloodWarProxy.NAME) as BloodWarProxy;
         switch(param1.getName())
         {
            case NoticeConst.RE_BLOOD_BUT_TAKE_COUNT:
               this.showHander();
         }
      }
      
      override public function onRemove() : void
      {
         this._ui = null;
         super.onRemove();
      }
   }
}

