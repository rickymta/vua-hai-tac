package experienceplate.mediator
{
   import experienceplate.proxy.ExperiencePlateProxy;
   import experienceplate.view.ExperiencePlateBatchWindow;
   import flash.events.Event;
   import flash.events.MouseEvent;
   import flash.geom.Point;
   import flash.utils.setTimeout;
   import game.data.MainData;
   import game.data.PirateMediator;
   import game.data.closeNoticeData.CloseNoticeFuncNode;
   import game.manager.XmlManager;
   import game.mvc.NoticeConst;
   import mmo.Core;
   import mmo.ui.control.PopUpCenter;
   import mmo.ui.control.button.SwitchButton;
   import mmo.ui.control.window.ConfirmSwitchShowWindow;
   import mmo.ui.event.ButtonEvent;
   import mx.utils.StringUtil;
   import org.puremvc.as3.interfaces.INotification;
   import util.Globalization;
   
   public class ExperiencePlateBatchMediator extends PirateMediator
   {
      
      public static const NAME:String = "ExperiencePlateBatchMediator";
      
      private var _ui:ExperiencePlateBatchWindow;
      
      private var index:int;
      
      public function ExperiencePlateBatchMediator(param1:String = null, param2:Object = null)
      {
         super(param1,param2);
         this._ui = param2 as ExperiencePlateBatchWindow;
         this._ui.showHander = this.showHander;
         this._ui.originalBtn.addEventListener(MouseEvent.MOUSE_DOWN,this.onOriginalBtn);
         this._ui.doubleBtn.addEventListener(MouseEvent.MOUSE_DOWN,this.onDoubleBtn);
         this._ui.tripleBtn.addEventListener(MouseEvent.MOUSE_DOWN,this.onTripleBtn);
         this._ui.fourfoldBtn.addEventListener(MouseEvent.MOUSE_DOWN,this.onFourfoldBtn);
         this._ui.okBtn.addEventListener(MouseEvent.MOUSE_DOWN,this.onOkBtn);
         this._ui.cancleBtn.addEventListener(MouseEvent.MOUSE_DOWN,this.onCancleBtn);
      }
      
      protected function onInputChange(param1:Event) : void
      {
         this.onChange();
      }
      
      protected function onOkBtn(param1:MouseEvent) : void
      {
         var param0:int;
         var str:String;
         var arr:Array;
         var ticket:int;
         var gold:int;
         var needGold:int;
         var vv:int;
         var batchInputValue:int = 0;
         var pop:ConfirmSwitchShowWindow = null;
         var dt:Array = null;
         var _check:Function = null;
         var event:MouseEvent = param1;
         _check = function():void
         {
            dt = MainData.getInstance().closeGoldNoticeData.setCloseGoldNotic(CloseNoticeFuncNode.NODE_EXPERIENCE_PLATE,(pop.cbAlertAgain as SwitchButton).isCheck);
            sendNotification(NoticeConst.CS_SET_COSTNOTICE,dt);
         };
         batchInputValue = this.correctionValue(this._ui.batchInput.text);
         var np:Point = new Point(Core.stgW >> 1,Core.stgH >> 1);
         if(this.proxy.reachmaxlevel)
         {
            sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":Globalization.getString("experienceplate.25"),
               "point":np
            });
            return;
         }
         if(this.index < 0)
         {
            sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":Globalization.getString("experienceplate.16"),
               "point":np
            });
            return;
         }
         if(int(batchInputValue) == 0)
         {
            sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":Globalization.getString("experienceplate.36"),
               "point":np
            });
            return;
         }
         param0 = this.index;
         param1 = int(batchInputValue);
         str = XmlManager.roulette.elements()[0].@timesGold.toString();
         arr = str.split(",");
         ticket = int(XmlManager.roulette.elements()[0].@gold);
         gold = int(arr[param0].split("|")[1]) + ticket;
         if(this.proxy.freeTimes + this.proxy.goldTimes < param1)
         {
            sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":StringUtil.substitute(Globalization.getString("experienceplate.19"),this.proxy.freeTimes,this.proxy.goldTimes,param1),
               "point":np
            });
            return;
         }
         needGold = param1 * gold - ticket * Math.min(this.proxy.freeTimes,param1);
         if(MainData.getInstance().userData.gold_num < needGold)
         {
            sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":StringUtil.substitute(Globalization.getString("experienceplate.20"),needGold),
               "point":np
            });
            return;
         }
         vv = int(arr[param0].split("|")[0]);
         if(!MainData.getInstance().closeGoldNoticeData.isCloseGoldNotice(CloseNoticeFuncNode.NODE_EXPERIENCE_PLATE))
         {
            pop = PopUpCenter.confirmSwitchShowWin(Core.popContainer,"ExperiencePlateBatch",StringUtil.substitute(Globalization.getString("experienceplate.23"),needGold),function():void
            {
               sendNotification(NoticeConst.CS_EXPERIENCE_PLATE_BATCH,{
                  "times":index,
                  "count":int(batchInputValue)
               });
            },null,0,true);
            (pop.cbAlertAgain as SwitchButton).addEventListener(ButtonEvent.Button_Update,_check);
            setTimeout(function():void
            {
               pop && Core.popContainer.addChild(pop);
            },100);
         }
         else
         {
            sendNotification(NoticeConst.CS_EXPERIENCE_PLATE_BATCH,{
               "times":this.index,
               "count":int(batchInputValue)
            });
         }
      }
      
      protected function get proxy() : ExperiencePlateProxy
      {
         return facade.retrieveProxy(ExperiencePlateProxy.NAME) as ExperiencePlateProxy;
      }
      
      protected function onCancleBtn(param1:MouseEvent) : void
      {
         this._ui.close();
      }
      
      protected function onFourfoldBtn(param1:MouseEvent) : void
      {
         var event:MouseEvent = param1;
         this.unSelectAll();
         setTimeout(function():void
         {
            _ui.fourfoldBtn.goState(2);
         },100);
         this._ui.fourfoldBtn.mouseChildren = this._ui.fourfoldBtn.mouseEnabled = false;
         this.index = 3;
      }
      
      protected function onTripleBtn(param1:MouseEvent) : void
      {
         var event:MouseEvent = param1;
         this.unSelectAll();
         setTimeout(function():void
         {
            _ui.tripleBtn.goState(2);
         },100);
         this._ui.tripleBtn.mouseChildren = this._ui.tripleBtn.mouseEnabled = false;
         this.index = 2;
      }
      
      protected function onDoubleBtn(param1:MouseEvent) : void
      {
         var event:MouseEvent = param1;
         this.unSelectAll();
         setTimeout(function():void
         {
            _ui.doubleBtn.goState(2);
         },100);
         this._ui.doubleBtn.mouseChildren = this._ui.doubleBtn.mouseEnabled = false;
         this.index = 1;
      }
      
      protected function onOriginalBtn(param1:MouseEvent) : void
      {
         var event:MouseEvent = param1;
         this.unSelectAll();
         setTimeout(function():void
         {
            _ui.originalBtn.goState(2);
         },100);
         this._ui.originalBtn.mouseChildren = this._ui.originalBtn.mouseEnabled = false;
         this.index = 0;
      }
      
      private function unSelectAll() : void
      {
         this._ui.originalBtn.goState(0);
         this._ui.doubleBtn.goState(0);
         this._ui.tripleBtn.goState(0);
         this._ui.fourfoldBtn.goState(0);
         this._ui.originalBtn.mouseChildren = this._ui.originalBtn.mouseEnabled = this._ui.doubleBtn.mouseChildren = this._ui.doubleBtn.mouseEnabled = this._ui.tripleBtn.mouseChildren = this._ui.tripleBtn.mouseEnabled = this._ui.fourfoldBtn.mouseChildren = this._ui.fourfoldBtn.mouseEnabled = true;
      }
      
      private function showHander(param1:* = null) : void
      {
         this.index = -1;
         this._ui.addEventListener(Event.ENTER_FRAME,this.onInputChange);
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         switch(param1.getName())
         {
            case NoticeConst.RE_EXPERIENCE_PLATE_BATCH:
               this._ui.close();
         }
      }
      
      override public function listNotificationInterests() : Array
      {
         return [NoticeConst.RE_EXPERIENCE_PLATE_BATCH];
      }
      
      override public function onRemove() : void
      {
         this._ui.removeEventListener(Event.ENTER_FRAME,this.onInputChange);
         this._ui = null;
         super.onRemove();
      }
      
      private function onChange() : void
      {
         this._ui.batchInput.text = String(this.correctionValue(this._ui.batchInput.text));
         if(this.index < 0)
         {
            this._ui.infoAlertText.text = "";
            return;
         }
         var _loc1_:String = XmlManager.roulette.elements()[0].@timesGold.toString();
         var _loc2_:Array = _loc1_.split(",");
         var _loc3_:int = int(XmlManager.roulette.elements()[0].@gold);
         var _loc4_:int = int(_loc2_[this.index].split("|")[1]) + _loc3_;
         var _loc5_:int = isNaN(Number(this._ui.batchInput.text)) ? 0 : int(this._ui.batchInput.text);
         _loc5_ = Math.min(this.proxy.freeTimes + this.proxy.goldTimes,_loc5_);
         this._ui.infoAlertText.text = StringUtil.substitute(Globalization.getString("experienceplate.14"),_loc5_,Math.max(0,_loc5_ * _loc4_ - _loc3_ * Math.min(this.proxy.freeTimes,_loc5_)));
      }
      
      private function correctionValue(param1:String) : int
      {
         var _loc5_:String = null;
         var _loc6_:Array = null;
         var _loc7_:int = 0;
         var _loc8_:int = 0;
         if(this.proxy.freeTimes + this.proxy.goldTimes == 0)
         {
            return 0;
         }
         var _loc2_:int = int.MAX_VALUE;
         var _loc3_:int = int(XmlManager.roulette.elements()[0].@gold);
         if(this.index >= 0)
         {
            _loc5_ = XmlManager.roulette.elements()[0].@timesGold.toString();
            _loc6_ = _loc5_.split(",");
            _loc7_ = int(_loc6_[this.index].split("|")[1]) + _loc3_;
            _loc8_ = MainData.getInstance().userData.gold_num + _loc3_ * this.proxy.freeTimes;
            _loc2_ = Math.floor(_loc8_ / _loc7_);
         }
         if(_loc2_ == 0)
         {
            return 0;
         }
         var _loc4_:Number = Number(param1);
         if(isNaN(_loc4_))
         {
            return 1;
         }
         if(_loc4_ > this.proxy.freeTimes + this.proxy.goldTimes)
         {
            return Math.min(_loc2_,this.proxy.freeTimes + this.proxy.goldTimes);
         }
         _loc4_ = int(_loc4_);
         if(_loc4_ <= 0)
         {
            return 1;
         }
         return Math.min(_loc4_,_loc2_);
      }
   }
}

