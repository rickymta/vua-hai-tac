package rondombox.mediator
{
   import flash.display.DisplayObject;
   import flash.display.MovieClip;
   import flash.events.Event;
   import flash.events.MouseEvent;
   import game.data.MainData;
   import game.data.PirateMediator;
   import game.mvc.NoticeConst;
   import game.mvc.module.ModuleName;
   import game.mvc.module.ModuleParams;
   import mmo.ui.control.PopUpCenter;
   import mmo.ui.control.window.ConfirmWindow;
   import mmo.utils.GeneralUtil;
   import mx.utils.StringUtil;
   import org.puremvc.as3.interfaces.INotification;
   import rondombox.proxy.RondomBoxProxy;
   import rondombox.view.RondomBoxWindow;
   import util.Globalization;
   import util.addZero;
   import util.openModule;
   
   public class RondomBoxMediator extends PirateMediator
   {
      
      public static const NAME:String = "rondombox.mediator.RondomBoxMediator";
      
      private var _ui:RondomBoxWindow;
      
      public function RondomBoxMediator(param1:Object = null)
      {
         super(NAME,param1);
         this._ui = param1 as RondomBoxWindow;
         this.ui.showHander = this.showHander;
         this.ui.greenBoxOnce.addEventListener(MouseEvent.CLICK,this.onGreenOnce);
         this.ui.purpleBoxOnce.addEventListener(MouseEvent.CLICK,this.onPurpleOnce);
         this.ui.orangeBoxOnce.addEventListener(MouseEvent.CLICK,this.onOrangeOnce);
         this.ui.greenBox.addEventListener(MouseEvent.CLICK,this.onGreen);
         this.ui.purpleBox.addEventListener(MouseEvent.CLICK,this.onPurple);
         this.ui.orangeBox.addEventListener(MouseEvent.CLICK,this.onOrange);
         this.ui.keyBtn.addEventListener(MouseEvent.CLICK,this.onKey);
         this.ui.goldBtn.addEventListener(MouseEvent.CLICK,this.onGold);
         this.ui.addEventListener(Event.ENTER_FRAME,this.onEnterFrame);
      }
      
      protected function onEnterFrame(param1:Event) : void
      {
         this.proxy.conrrectCount(this.ui.countInputPurple);
         this.proxy.conrrectCount(this.ui.countInputOrange);
      }
      
      protected function onOrangeOnce(param1:MouseEvent) : void
      {
         this.proxy.openBox(1,2);
      }
      
      protected function onPurpleOnce(param1:MouseEvent) : void
      {
         this.proxy.openBox(1,1);
      }
      
      protected function onGreenOnce(param1:MouseEvent) : void
      {
         this.proxy.openBox(1,0);
      }
      
      protected function onGold(param1:MouseEvent) : void
      {
         this.doExchange(2,int(this.ui.countInputOrange.text));
      }
      
      protected function onKey(param1:MouseEvent) : void
      {
         this.doExchange(1,int(this.ui.countInputPurple.text));
      }
      
      protected function doExchange(param1:int, param2:int) : void
      {
         var needGold:int = 0;
         var pop:ConfirmWindow = null;
         var go:Function = null;
         var type:int = param1;
         var count:int = param2;
         go = function():void
         {
            sendNotification(NoticeConst.CS_RONDOM_BOX_EXCHANGE,{
               "type":type,
               "count":count,
               "gold":needGold
            });
         };
         var arr:Array = this.proxy.config.@item.toString().split(",");
         var costKey:int = this.proxy.costKey(type,count);
         var keyCount:int = int(MainData.getInstance().bagData.userBag.numItems(int(arr[type - 1].split("|")[0])));
         costKey = Math.min(costKey,keyCount);
         needGold = this.proxy.keyPrice(type,count) - this.proxy.keyPrice(type - 1,costKey);
         if(needGold > MainData.getInstance().userData.gold_num)
         {
            sendNotification(NoticeConst.POP_TEXT_TIPS,{"text":StringUtil.substitute(Globalization.getString("rondombox.18"),this.proxy.keyNames[type - 1],needGold)});
            return;
         }
         if(needGold)
         {
            pop = PopUpCenter.confirmWin(StringUtil.substitute(Globalization.getString("rondombox.11"),this.proxy.costLang(costKey,type - 1,needGold),count,this.proxy.keyNames[type]),go,null,0,true);
         }
         else
         {
            go();
         }
      }
      
      protected function onOrange(param1:MouseEvent) : void
      {
         this.boxOpen(2);
      }
      
      protected function onPurple(param1:MouseEvent) : void
      {
         this.boxOpen(1);
      }
      
      protected function onGreen(param1:MouseEvent) : void
      {
         this.boxOpen(0);
      }
      
      protected function boxOpen(param1:int) : void
      {
         openModule(ModuleName.RONDOM_BOX_OPEN_WINDOW,true,param1,true,true);
      }
      
      private function showHander(param1:Object = null) : void
      {
         var _loc3_:Array = null;
         var _loc4_:Array = null;
         var _loc5_:String = null;
         var _loc6_:int = 0;
         var _loc7_:Date = null;
         var _loc8_:Date = null;
         this.initKeyCount();
         var _loc2_:Array = this.proxy.config.@dropitems.toString().split(",");
         _loc3_ = [];
         _loc4_ = _loc2_[2].split("|");
         for each(_loc5_ in _loc4_)
         {
            _loc3_.push({"id":int(_loc5_)});
         }
         this.ui.orangeList.addItems(_loc3_);
         _loc6_ = int(_loc3_.length);
         _loc3_ = [];
         _loc4_ = _loc2_[1].split("|");
         for each(_loc5_ in _loc4_)
         {
            _loc3_.push({"id":int(_loc5_)});
         }
         this.ui.purpleList.addItems(_loc3_);
         this.ui.purpleListArea.y = this.ui.orangeListArea.y + 25 + 10 + Math.ceil(_loc6_ / 4) * 50;
         _loc6_ = int(_loc3_.length);
         _loc3_ = [];
         _loc4_ = _loc2_[0].split("|");
         for each(_loc5_ in _loc4_)
         {
            _loc3_.push({"id":int(_loc5_)});
         }
         this.ui.greenList.addItems(_loc3_);
         this.ui.greenListArea.y = this.ui.purpleListArea.y + 25 + 10 + Math.ceil(_loc6_ / 4) * 50;
         this.ui.orangeListArea.visible = this.ui.purpleListArea.visible = this.ui.greenListArea.visible = true;
         _loc7_ = GeneralUtil.parseDate(this.proxy.config.@opentime.toString());
         _loc8_ = GeneralUtil.parseDate(this.proxy.config.@endtime.toString());
         this.ui.activeTimeLabel.text = StringUtil.substitute(Globalization.getString("change.6"),StringUtil.substitute(Globalization.getString("prize.5"),_loc7_.getFullYear().toString(),addZero((_loc7_.getMonth() + 1).toString(),2),addZero(_loc7_.getDate().toString(),2),addZero(_loc7_.getHours().toString(),2),addZero(_loc7_.getMinutes().toString(),2),addZero(_loc7_.getSeconds().toString(),2)),StringUtil.substitute(Globalization.getString("prize.5"),_loc8_.getFullYear().toString(),addZero((_loc8_.getMonth() + 1).toString(),2),addZero(_loc8_.getDate().toString(),2),addZero(_loc8_.getHours().toString(),2),addZero(_loc8_.getMinutes().toString(),2),addZero(_loc8_.getSeconds().toString(),2)));
      }
      
      private function initKeyCount() : void
      {
         this.ui.greenLabel.text = MainData.getInstance().bagData.userBag.numItems(int(this.proxy.greenId)).toString();
         this.ui.purpleLabel.text = MainData.getInstance().bagData.userBag.numItems(int(this.proxy.purpleId)).toString();
         this.ui.orangeLabel.text = MainData.getInstance().bagData.userBag.numItems(int(this.proxy.orangeId)).toString();
      }
      
      override public function listNotificationInterests() : Array
      {
         return [NoticeConst.RE_RONDOM_BOX_OPEN,NoticeConst.RONDOM_BOX_SHOW_OPEN_SINGLE,NoticeConst.RONDOM_BOX_SHOW_OPEN_END];
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         var _loc2_:int = 0;
         var _loc3_:Array = [this.ui.greenBoxMc,this.ui.purpleBoxMc,this.ui.orangeBoxMc];
         var _loc4_:Array = [this.ui.greenBoxOnce,this.ui.purpleBoxOnce,this.ui.orangeBoxOnce];
         switch(param1.getName())
         {
            case NoticeConst.RE_RONDOM_BOX_OPEN:
               this.initKeyCount();
               sendNotification(NoticeConst.HANDLE_MODULE,new ModuleParams(ModuleName.RONDOM_BOX_OPEN_WINDOW,ModuleParams.act_Close));
               break;
            case NoticeConst.RONDOM_BOX_SHOW_OPEN_SINGLE:
               _loc2_ = int(param1.getBody());
               (_loc4_[_loc2_] as DisplayObject).visible = false;
               (_loc3_[_loc2_] as MovieClip).visible = true;
               (_loc3_[_loc2_] as MovieClip).gotoAndPlay(1);
               break;
            case NoticeConst.RONDOM_BOX_SHOW_OPEN_END:
               _loc2_ = int(param1.getBody());
               _loc2_ = int(param1.getBody());
               (_loc4_[_loc2_] as DisplayObject).visible = true;
               (_loc3_[_loc2_] as MovieClip).visible = false;
               (_loc3_[_loc2_] as MovieClip).gotoAndStop(1);
         }
      }
      
      public function get proxy() : RondomBoxProxy
      {
         return facade.retrieveProxy(RondomBoxProxy.NAME) as RondomBoxProxy;
      }
      
      override public function onRemove() : void
      {
         this._ui = null;
      }
      
      public function get ui() : RondomBoxWindow
      {
         return this._ui;
      }
   }
}

