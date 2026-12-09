package experienceplate.mediator
{
   import experienceplate.proxy.ExperiencePlateProxy;
   import experienceplate.view.ExperiencePlateHelpWindow;
   import experienceplate.view.ExperiencePlateWindow;
   import flash.events.Event;
   import flash.events.MouseEvent;
   import flash.events.TextEvent;
   import flash.geom.Point;
   import flash.utils.setTimeout;
   import game.data.MainData;
   import game.data.PirateMediator;
   import game.data.closeNoticeData.CloseNoticeFuncNode;
   import game.manager.XmlManager;
   import game.mvc.NoticeConst;
   import game.mvc.module.ModuleManager;
   import game.mvc.module.ModuleName;
   import game.mvc.module.ModuleParams;
   import mmo.Core;
   import mmo.ui.control.PopUpCenter;
   import mmo.ui.control.button.SwitchButton;
   import mmo.ui.control.window.ConfirmSwitchShowWindow;
   import mmo.ui.event.ButtonEvent;
   import mx.utils.StringUtil;
   import org.puremvc.as3.interfaces.INotification;
   import util.Globalization;
   import util.openModule;
   
   public class ExperiencePlateMediator extends PirateMediator
   {
      
      public static const NAME:String = "ExperiencePlateMediator";
      
      private var _ui:ExperiencePlateWindow;
      
      public function ExperiencePlateMediator(param1:String = null, param2:Object = null)
      {
         super(param1,param2);
         this._ui = param2 as ExperiencePlateWindow;
         this._ui.showHander = this.showHander;
         this._ui.btnGo.addEventListener(MouseEvent.CLICK,this.onGo);
         this._ui.btnImmediate.addEventListener(MouseEvent.CLICK,this.onImmediate);
         this._ui.batchBtn.addEventListener(MouseEvent.CLICK,this.onBatchBtn);
         this._ui.helpBtn.addEventListener(MouseEvent.CLICK,this.onHelp);
         this._ui.addEventListener("ExperiencePlateTurnEnd",this.onStart2);
      }
      
      protected function onHelp(param1:MouseEvent) : void
      {
         PopUpCenter.addPopUp(ExperiencePlateHelpWindow.NAME,new ExperiencePlateHelpWindow(),true,true);
      }
      
      protected function get proxy() : ExperiencePlateProxy
      {
         return facade.retrieveProxy(ExperiencePlateProxy.NAME) as ExperiencePlateProxy;
      }
      
      protected function onFourfoldBtn(param1:MouseEvent) : void
      {
         this.takeByTimes(3);
      }
      
      protected function onTripleBtn(param1:MouseEvent) : void
      {
         this.takeByTimes(2);
      }
      
      protected function onDoubleBtn(param1:MouseEvent) : void
      {
         this.takeByTimes(1);
      }
      
      protected function onOriginalBtn(param1:MouseEvent) : void
      {
         this.takeByTimes(0);
      }
      
      private function takeByTimes(param1:int) : void
      {
         var pop:ConfirmSwitchShowWindow = null;
         var dt:Array = null;
         var _check:Function = null;
         var times:int = param1;
         _check = function():void
         {
            dt = MainData.getInstance().closeGoldNoticeData.setCloseGoldNotic(CloseNoticeFuncNode.NODE_EXPERIENCE_PLATE,(pop.cbAlertAgain as SwitchButton).isCheck);
            sendNotification(NoticeConst.CS_SET_COSTNOTICE,dt);
         };
         var np:Point = new Point(Core.stgW >> 1,Core.stgH >> 1);
         var str:String = XmlManager.roulette.elements()[0].@timesGold.toString();
         var arr:Array = str.split(",");
         var gold:int = int(arr[times].split("|")[1]);
         if(!this.proxy.useFree && MainData.getInstance().userData.gold_num < gold)
         {
            sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":StringUtil.substitute(Globalization.getString("experienceplate.20"),gold),
               "point":np
            });
            return;
         }
         if(times != 0 && !MainData.getInstance().closeGoldNoticeData.isCloseGoldNotice(CloseNoticeFuncNode.NODE_EXPERIENCE_PLATE))
         {
            pop = PopUpCenter.confirmSwitchShowWin(this._ui,"ExperiencePlate",StringUtil.substitute(Globalization.getString("experienceplate.22"),gold),function():void
            {
               sendNotification(NoticeConst.CS_EXPERIENCE_PLATE_RECIEVE_EXP,times);
            },null,0,true);
            (pop.cbAlertAgain as SwitchButton).addEventListener(ButtonEvent.Button_Update,_check);
         }
         else
         {
            sendNotification(NoticeConst.CS_EXPERIENCE_PLATE_RECIEVE_EXP,times);
         }
      }
      
      private function resetIndex(param1:int, param2:int, param3:int, param4:Boolean, param5:Boolean = false) : void
      {
         this.proxy.freeTimes = param1;
         this.proxy.rouletteIndex = param3;
         this.proxy.goldTimes = param2;
         this.proxy.useFree = param4;
         this._ui.freeTimes.text = StringUtil.substitute(Globalization.getString("experienceplate.6"),param1);
         this._ui.goldTimes.text = StringUtil.substitute(Globalization.getString("experienceplate.7"),param2);
         if(this.proxy.rouletteIndex >= 0)
         {
            this._ui.endTurn(360 / 8 * this.proxy.rouletteIndex,param5);
         }
         else
         {
            this._ui.endTurn(0,param5);
         }
         this._ui.batchBtn.enabled = true;
         this._ui.btnGo.enabled = true;
      }
      
      protected function onBatchBtn(param1:MouseEvent) : void
      {
         var _loc2_:Point = new Point(Core.stgW >> 1,Core.stgH >> 1);
         if(this.proxy.goldTimes + this.proxy.freeTimes == 0)
         {
            sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":Globalization.getString("experienceplate.37"),
               "point":_loc2_
            });
            return;
         }
         openModule("ExperiencePlateBatchWindow",true,null,true,true);
      }
      
      protected function onImmediate(param1:MouseEvent) : void
      {
         this._ui.playEffect(6);
         this._ui.endTurn(360 / 8 * 1);
      }
      
      protected function onGo(param1:MouseEvent) : void
      {
         var gold:int;
         var pop:ConfirmSwitchShowWindow = null;
         var dt:Array = null;
         var _check:Function = null;
         var event:MouseEvent = param1;
         _check = function():void
         {
            dt = MainData.getInstance().closeGoldNoticeData.setCloseGoldNotic(CloseNoticeFuncNode.NODE_EXPERIENCE_PLATE,(pop.cbAlertAgain as SwitchButton).isCheck);
            sendNotification(NoticeConst.CS_SET_COSTNOTICE,dt);
         };
         var doGo:Function = function():void
         {
            _ui.beginTurn();
            _ui.btnGo.enabled = false;
            _ui.batchBtn.enabled = false;
            sendNotification(NoticeConst.CS_EXPERIENCE_PLATE_START);
         };
         var np:Point = new Point(Core.stgW >> 1,Core.stgH >> 1);
         if(this.proxy.reachmaxlevel)
         {
            sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":Globalization.getString("experienceplate.25"),
               "point":np
            });
            return;
         }
         if(this.proxy.freeTimes == 0 && this.proxy.goldTimes == 0)
         {
            sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":Globalization.getString("experienceplate.21"),
               "point":np
            });
            return;
         }
         gold = int(XmlManager.roulette.elements()[0].@gold);
         if(this.proxy.freeTimes == 0 && MainData.getInstance().userData.gold_num < gold)
         {
            sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":StringUtil.substitute(Globalization.getString("experienceplate.20"),gold),
               "point":np
            });
            return;
         }
         if(this.proxy.freeTimes == 0 && !MainData.getInstance().closeGoldNoticeData.isCloseGoldNotice(CloseNoticeFuncNode.NODE_EXPERIENCE_PLATE))
         {
            pop = PopUpCenter.confirmSwitchShowWin(this._ui,"ExperiencePlate",StringUtil.substitute(Globalization.getString("experienceplate.30"),gold),function():void
            {
               doGo();
            },null,0,true);
            (pop.cbAlertAgain as SwitchButton).addEventListener(ButtonEvent.Button_Update,_check);
         }
         else
         {
            doGo();
         }
      }
      
      protected function onChange(param1:TextEvent) : void
      {
      }
      
      private function showHander(param1:* = null) : void
      {
         sendNotification(NoticeConst.CS_EXPERIENCE_PLATE_INIT);
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         var index:int = 0;
         var notification:INotification = param1;
         switch(notification.getName())
         {
            case NoticeConst.RE_EXPERIENCE_PLATE_INIT:
               this.resetIndex(notification.getBody().freecount,notification.getBody().count,notification.getBody().areaid - 1,notification.getBody().usefree,true);
               if(this.proxy.rouletteIndex >= 0)
               {
                  this.showTake();
               }
               break;
            case NoticeConst.RE_EXPERIENCE_PLATE_START:
               setTimeout(this.onStart,200,notification.getBody());
               break;
            case NoticeConst.RE_EXPERIENCE_PLATE_RECIEVE_EXP:
               index = this.proxy.rouletteIndex;
               this.resetIndex(this.proxy.freeTimes,this.proxy.goldTimes,-1,this.proxy.useFree,true);
               if(ModuleManager.instance.chkModuleIsOpen(ModuleName.EXPERIENCE_PLATE_TAKE_WINDOW))
               {
                  sendNotification(NoticeConst.HANDLE_MODULE,new ModuleParams(ModuleName.EXPERIENCE_PLATE_TAKE_WINDOW,ModuleParams.act_Close));
               }
               setTimeout(function():void
               {
                  _ui.playEffect(index);
               },100);
               break;
            case NoticeConst.RE_EXPERIENCE_PLATE_BATCH:
               this.resetIndex(this.proxy.freeTimes,this.proxy.goldTimes,0,this.proxy.useFree,true);
               setTimeout(function():void
               {
                  _ui.playEffect();
               },100);
               break;
            case NoticeConst.EXPERIENCE_PLATE_DO_TAKE:
               this.takeByTimes(int(notification.getBody()));
         }
      }
      
      private function onStart(param1:Object) : void
      {
         this.proxy.freeTimes = param1.freecount;
         this.proxy.goldTimes = param1.count;
         this.proxy.rouletteIndex = param1.areaid - 1;
         this.proxy.useFree = param1.usefree;
         this._ui.endTurn(360 / 8 * this.proxy.rouletteIndex,false);
      }
      
      private function onStart2(param1:Event) : void
      {
         this.resetIndex(this.proxy.freeTimes,this.proxy.goldTimes,this.proxy.rouletteIndex,this.proxy.useFree,true);
         this.showTake();
      }
      
      private function showTake() : void
      {
         var _loc1_:Array = XmlManager.roulette.elements()[0].@addTime.toString().split("|");
         var _loc2_:int = MainData.getInstance().groupData.roleModle.level + int(XmlManager.roulette.elements()[0].@expAdd);
         var _loc3_:int = int(_loc2_ * int(XmlManager.roulette.elements()[0].@expBase));
         var _loc4_:int = _loc3_ * int(_loc1_[this.proxy.rouletteIndex]);
         openModule(ModuleName.EXPERIENCE_PLATE_TAKE_WINDOW,true,{"exp":_loc4_},true,true);
      }
      
      override public function listNotificationInterests() : Array
      {
         return [NoticeConst.RE_EXPERIENCE_PLATE_INIT,NoticeConst.RE_EXPERIENCE_PLATE_START,NoticeConst.RE_EXPERIENCE_PLATE_RECIEVE_EXP,NoticeConst.RE_EXPERIENCE_PLATE_BATCH,NoticeConst.EXPERIENCE_PLATE_DO_TAKE];
      }
      
      override public function onRemove() : void
      {
         this._ui = null;
         super.onRemove();
      }
   }
}

