package bloodwar.mediator
{
   import bloodwar.event.BloodWarEvent;
   import bloodwar.proxy.BloodWarProxy;
   import bloodwar.view.BloodWarFailWindow;
   import flash.events.MouseEvent;
   import flash.geom.Point;
   import game.data.MainData;
   import game.data.PirateMediator;
   import game.mvc.NoticeConst;
   import game.mvc.module.ModuleName;
   import game.mvc.module.ModuleParams;
   import mmo.Core;
   import mmo.ext.filter.FilterLib;
   import mmo.ui.control.PopUpCenter;
   import mx.utils.StringUtil;
   import org.puremvc.as3.interfaces.INotification;
   import util.Globalization;
   
   public class BloodWarFailMediator extends PirateMediator
   {
      
      public static var NAME:String = "BloodWarFailMediator";
      
      private var _ui:BloodWarFailWindow;
      
      private var price:int;
      
      public function BloodWarFailMediator(param1:String = null, param2:Object = null)
      {
         super(NAME,param2);
         this._ui = param2 as BloodWarFailWindow;
         this._ui.showHander = this.showHander;
         this._ui.takeBtn.addEventListener(MouseEvent.CLICK,this.onBuyTakeBtn);
         this._ui.giveupBtn.addEventListener(MouseEvent.CLICK,this.onGiveupBtn);
      }
      
      protected function onBuyTakeBtn(param1:MouseEvent) : void
      {
         var msg:String;
         var proxy:BloodWarProxy = null;
         var event:MouseEvent = param1;
         proxy = this.facade.retrieveProxy(BloodWarProxy.NAME) as BloodWarProxy;
         var user:Object = proxy.userDic[MainData.getInstance().userData.uid];
         if(MainData.getInstance().userData.gold_num < this.price)
         {
            sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":Globalization.getString("bloodwar.74"),
               "point":new Point((Core.stgW >> 1) - 40,Core.stgH >> 1)
            });
            return;
         }
         msg = StringUtil.substitute(Globalization.getString("bloodwar.69"),this.price);
         PopUpCenter.confirmWin(msg,function():void
         {
            proxy.windowMustOpen = false;
            sendNotification(NoticeConst.CS_BLOOD_BUY_FAIL_COUNT);
         },null,0,true);
      }
      
      protected function onGiveupBtn(param1:MouseEvent) : void
      {
         var _loc2_:BloodWarProxy = this.facade.retrieveProxy(BloodWarProxy.NAME) as BloodWarProxy;
         var _loc3_:Object = _loc2_.userDic[MainData.getInstance().userData.uid];
         if(!_loc3_.leader)
         {
            return;
         }
         if(_loc2_.currentStar == 0)
         {
            sendNotification(NoticeConst.CLOSE_BLOOD_WAR);
         }
         else
         {
            sendNotification(NoticeConst.CS_BLOOD_END_OPRATION,1);
         }
         sendNotification(NoticeConst.CS_BLOOD_END_OPRATION,_loc2_.currentStar);
      }
      
      private function showHander(param1:Object) : void
      {
         var _loc2_:BloodWarProxy = this.facade.retrieveProxy(BloodWarProxy.NAME) as BloodWarProxy;
         _loc2_.windowMustOpen = true;
         var _loc3_:Boolean = Boolean(_loc2_.userDic[MainData.getInstance().userData.uid].leader);
         this._ui.levelLabel.htmlText = StringUtil.substitute(Globalization.getString("bloodwar.33"),_loc2_.finish ? _loc2_.lastLevel() : _loc2_.currentLevel - 1);
         this._ui.totalLabel.htmlText = StringUtil.substitute(Globalization.getString("bloodwar.34"),_loc2_.currentStar);
         if(_loc2_.couldBuyFailCount == 0)
         {
            this._ui.tipLabel.text = Globalization.getString("bloodwar.71");
            this._ui.tipLabel.x = 100;
            this._ui.takeBtn.visible = false;
            this._ui.giveupBtn.x = 140;
            return;
         }
         var _loc4_:Array = _loc2_.conf.@buyFailPrice.toString().split("|");
         this.price = int(_loc4_[_loc4_.length - _loc2_.couldBuyFailCount]);
         if(!_loc3_)
         {
            this._ui.giveupBtn.mouseChildren = this._ui.giveupBtn.mouseEnabled = false;
            this._ui.giveupBtn.filters = [FilterLib.enbaleFilter];
         }
      }
      
      protected function onSelected(param1:BloodWarEvent) : void
      {
         sendNotification(NoticeConst.CS_BLOOD_WAR_ATTRIBUTE,param1.para);
         sendNotification(NoticeConst.HANDLE_MODULE,new ModuleParams(ModuleName.BLOODY_ALLOCATION_STAR_WINDOW,ModuleParams.act_Close));
      }
      
      override public function listNotificationInterests() : Array
      {
         return [NoticeConst.RE_BLOOD_WAR_INIT];
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         var _loc2_:BloodWarProxy = this.facade.retrieveProxy(BloodWarProxy.NAME) as BloodWarProxy;
         switch(param1.getName())
         {
            case NoticeConst.RE_BLOOD_WAR_INIT:
         }
      }
      
      override public function onRemove() : void
      {
         this._ui = null;
         super.onRemove();
      }
   }
}

