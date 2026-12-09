package game.modules.pirateArena.view
{
   import flash.events.Event;
   import flash.events.MouseEvent;
   import game.data.MainData;
   import game.data.closeNoticeData.CloseNoticeFuncNode;
   import game.items.ItemManager;
   import game.items.framework.interfaces.IBasicInterface;
   import game.items.framework.items.Item;
   import game.manager.GlobalDataManager;
   import game.manager.UIManager;
   import game.manager.XmlManager;
   import game.modules.pirateArena.PirateArenaManager;
   import game.modules.pirateArena.proxy.PirateArenaProxy;
   import game.mvc.AppFacade;
   import game.mvc.NoticeConst;
   import game.mvc.module.ModuleName;
   import game.mvc.module.ModuleParams;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.control.PopUpCenter;
   import mmo.ui.control.UISprite;
   import mmo.ui.control.button.ImgButton;
   import mmo.ui.control.label.Label;
   import mmo.ui.control.window.ConfirmSwitchShowWindow;
   import mmo.utils.CountTimer;
   import mx.utils.StringUtil;
   import util.Globalization;
   import util.time.TimeManager;
   
   public class ResurrectionCountdown extends UISprite
   {
      
      private var _fightingTxt:Label;
      
      private var _fightingTimer:CountTimer;
      
      private var _resurrectionTxt:Label;
      
      private var _resurrectionTimer:CountTimer;
      
      private var _clearCDBtn:ImgButton;
      
      private var _bg:UISprite;
      
      public function ResurrectionCountdown()
      {
         super();
         this.initUI();
      }
      
      private function initUI() : void
      {
         this._bg = new UISprite();
         this._bg.graphics.beginFill(0,0);
         this._bg.graphics.drawRect(0,0,200,70);
         this._bg.graphics.endFill();
         this.addChild(this._bg);
         this._fightingTxt = new Label(Globalization.getString("arenas.9") + Globalization.getString("arenas.19"),TextFormatLib.format_0x00FF00_12px_s);
         this._fightingTxt.x = 5;
         this._fightingTxt.y = 10;
         this.addChild(this._fightingTxt);
         this._fightingTimer = new CountTimer();
         this._fightingTimer.addEventListener(CountTimer.EVENT_TIMER,this.onFightingTimerHandler);
         this._fightingTimer.addEventListener(CountTimer.EVENT_TIMERCOMPLETE,this.onFightingTimerCompleteHandler);
         this._resurrectionTxt = new Label("",TextFormatLib.format_0xFF0000_12px);
         this._resurrectionTxt.x = this._fightingTxt.x;
         this._resurrectionTxt.y = this._fightingTxt.y + this._fightingTxt.textHeight + 10;
         this.addChild(this._resurrectionTxt);
         this._resurrectionTimer = new CountTimer();
         this._resurrectionTimer.addEventListener(CountTimer.EVENT_TIMER,this.onResurrectionTimerHandler);
         this._resurrectionTimer.addEventListener(CountTimer.EVENT_TIMERCOMPLETE,this.onResurrectionTimerCompleteHandler);
         this._clearCDBtn = new ImgButton(UIManager.getMultiUISkin("btn_CD"));
         this._clearCDBtn.x = 130;
         this._clearCDBtn.y = 34;
         this._clearCDBtn.addEventListener(MouseEvent.CLICK,this.onClick);
         this.addChild(this._clearCDBtn);
         this.updateBtnState(false);
      }
      
      private function onClick(param1:MouseEvent) : void
      {
         var clickCheckHandler:Function;
         var okFun:Function;
         var proxy:PirateArenaProxy = null;
         var cdMoney:Number = NaN;
         var a:game.items.framework.items.Item = null;
         var iBasicInterface:IBasicInterface = null;
         var win:ConfirmSwitchShowWindow = null;
         var event:MouseEvent = param1;
         proxy = AppFacade.instance.retrieveProxy(PirateArenaProxy.NAME) as PirateArenaProxy;
         var arr:Array = XmlManager.arena.elements().@recovery_time_refreshitem.toString().split("|");
         var cdItemID:Number = Number(arr[0]);
         var cdItemCount:Number = Number(arr[1]);
         cdMoney = Number(XmlManager.arena.elements().@recovery_time_refreshgold);
         var vec:Vector.<game.items.framework.items.Item> = MainData.getInstance().bagData.userBag.listGridItems();
         var item:game.items.framework.items.Item = null;
         var itemCount:int = 0;
         for each(a in vec)
         {
            if(a.itemTemplateID == cdItemID)
            {
               item = a;
               break;
            }
         }
         if(item != null && item.item_num >= cdItemCount)
         {
            PopUpCenter.confirmWin(StringUtil.substitute(Globalization.getString("arenas.14"),item.name,cdItemCount),function():void
            {
               proxy.clearCD(0);
            },null,0,true);
         }
         else if(MainData.getInstance().closeGoldNoticeData.isCloseGoldNotice(CloseNoticeFuncNode.NODE_CLEAR_PIRATEARENA_CD))
         {
            if(MainData.getInstance().userData.gold_num >= cdMoney)
            {
               proxy.clearCD(1);
            }
            else
            {
               AppFacade.instance.sendNotification(NoticeConst.POP_TEXT_TIPS,{
                  "text":Globalization.getString("Gl.124"),
                  "textFormat":TextFormatLib.format_0xFF0000_12px_s
               });
            }
         }
         else
         {
            clickCheckHandler = function(param1:Event = null):void
            {
               var _loc2_:Array = MainData.getInstance().closeGoldNoticeData.setCloseGoldNotic(CloseNoticeFuncNode.NODE_CLEAR_PIRATEARENA_CD,win.cbAlertAgain.isCheck);
               AppFacade.instance.sendNotification(NoticeConst.CS_SET_COSTNOTICE,_loc2_);
            };
            okFun = function():void
            {
               if(MainData.getInstance().userData.gold_num >= cdMoney)
               {
                  proxy.clearCD(1);
               }
               else
               {
                  AppFacade.instance.sendNotification(NoticeConst.POP_TEXT_TIPS,{
                     "text":Globalization.getString("Gl.124"),
                     "textFormat":TextFormatLib.format_0xFF0000_12px_s
                  });
               }
            };
            if(item != null)
            {
               itemCount = item.item_num;
            }
            iBasicInterface = ItemManager.getInstance().getItemTemplate(cdItemID.toString());
            win = PopUpCenter.getWinByName(this.name + "confirmSwitchShowWindowResurrectionCountdown") as ConfirmSwitchShowWindow;
            win && (win.cbAlertAgain.isCheck = false);
            win = PopUpCenter.confirmSwitchShowWin(this,"ResurrectionCountdown",StringUtil.substitute(Globalization.getString("arenas.15"),iBasicInterface.name,itemCount,cdItemCount,cdMoney),okFun,clickCheckHandler,0,true);
            win.cbAlertAgain.addEventListener(MouseEvent.CLICK,clickCheckHandler);
         }
      }
      
      private function onFightingTimerHandler(param1:Event) : void
      {
         this._fightingTxt.text = Globalization.getString("arenas.9") + this._fightingTimer.nextTimeFormat;
      }
      
      private function onFightingTimerCompleteHandler(param1:Event) : void
      {
         this._fightingTxt.defaultTextFormat = TextFormatLib.format_0x00FF00_12px_s;
         this._fightingTxt.text = Globalization.getString("arenas.9") + Globalization.getString("arenas.19");
         if(PirateArenaManager.isAutoAttack)
         {
            AppFacade.instance.sendNotification(NoticeConst.SC_PIRATE_ARENA_AUTO_ATTACK);
         }
      }
      
      private function onResurrectionTimerHandler(param1:Event) : void
      {
         this._resurrectionTxt.text = Globalization.getString("arenas.13") + this._resurrectionTimer.nextTimeFormat;
      }
      
      private function onResurrectionTimerCompleteHandler(param1:Event) : void
      {
         if(PopUpCenter.containsWin(ModuleName.module_Formation))
         {
            AppFacade.instance.sendNotification(NoticeConst.HANDLE_MODULE,new ModuleParams(ModuleName.module_Formation,1));
         }
         if(PopUpCenter.containsWin(ModuleName.module_role_heroesPannel))
         {
            AppFacade.instance.sendNotification(NoticeConst.HANDLE_MODULE,new ModuleParams(ModuleName.module_role_heroesPannel,1));
         }
         AppFacade.instance.sendNotification(NoticeConst.UPDATE_PIRATEARENA_POSBTN_STATE,false);
         GlobalDataManager.instance.heroInfo.townTeamBossHp = GlobalDataManager.instance.heroInfo.townTeamBossMaxHp;
         this._resurrectionTxt.text = "";
         AppFacade.instance.sendNotification(NoticeConst.CLEAR_PIRATEARENACD);
         this.updateBtnState(false);
      }
      
      private function updateFightInfoHandler(param1:MouseEvent) : void
      {
      }
      
      private function onUpdateFightInfoHandler(param1:Event) : void
      {
      }
      
      private function onFightInfoCompleteHandler(param1:Event) : void
      {
      }
      
      public function update(param1:Object) : void
      {
         var _loc2_:int = (param1.cdEndTime - TimeManager.getInstance().getTime()) / 1000;
         if(_loc2_ > 0)
         {
            this._fightingTxt.defaultTextFormat = TextFormatLib.format_0xFF0000_12px;
            this._fightingTimer.stop();
            this._fightingTimer.start(_loc2_);
         }
         else
         {
            this.onFightingTimerCompleteHandler(null);
         }
         var _loc3_:int = (param1.reviveEndTime - TimeManager.getInstance().getTime()) / 1000;
         if(_loc3_ > 0)
         {
            AppFacade.instance.sendNotification(NoticeConst.UPDATE_PIRATEARENA_POSBTN_STATE,true);
            this._resurrectionTimer.stop();
            this._resurrectionTimer.start(_loc3_);
            this.updateBtnState(true);
         }
         else
         {
            AppFacade.instance.sendNotification(NoticeConst.UPDATE_PIRATEARENA_POSBTN_STATE,false);
            this._resurrectionTxt.text = "";
            this.updateBtnState(false);
         }
      }
      
      public function clearCD() : void
      {
         this._resurrectionTimer.stop();
         this.onResurrectionTimerCompleteHandler(null);
      }
      
      private function updateBtnState(param1:Boolean) : void
      {
         this._clearCDBtn.visible = param1;
      }
      
      public function updateFightInfoCd() : void
      {
      }
      
      public function close() : void
      {
         this._bg.graphics.clear();
         this._fightingTimer.stop();
         this._fightingTimer = null;
         this._resurrectionTimer.stop();
         this._resurrectionTimer = null;
      }
   }
}

