package game.modules.groupwar.warinfo.view
{
   import flash.display.Sprite;
   import flash.events.Event;
   import flash.events.MouseEvent;
   import flash.events.TextEvent;
   import flash.events.TimerEvent;
   import flash.utils.Timer;
   import game.core.scene.GameScene;
   import game.data.MainData;
   import game.data.PirateMediator;
   import game.data.groupwar.GroupWarData;
   import game.modules.MenuInfo;
   import game.modules.groupwar.utils.GL;
   import game.modules.groupwar.utils.TextureName;
   import game.modules.groupwar.warinfo.model.DataProxy;
   import game.modules.groupwar.warinfo.model.ServiceProxy;
   import game.modules.groupwar.warinfo.view.components.ReportComp;
   import game.modules.groupwar.warinfo.view.components.WarInfoComp;
   import game.mvc.NoticeConst;
   import game.mvc.module.ModuleName;
   import game.mvc.module.ModuleParams;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.control.PopUpCenter;
   import mmo.ui.control.button.SwitchButton;
   import mmo.ui.control.window.ConfirmSwitchShowWindow;
   import mmo.ui.event.ButtonEvent;
   import mx.utils.StringUtil;
   import org.puremvc.as3.interfaces.IMediator;
   import org.puremvc.as3.interfaces.INotification;
   import util.Globalization;
   import util.TextStyle;
   import util.time.TimeManager;
   
   public class WarInfoMediator extends PirateMediator implements IMediator
   {
      
      public static const NAME:String = "game.modules.groupwar.warinfo.view.WarInfoMediator";
      
      private var _noteName:String;
      
      private var _noteBody:Object;
      
      private var _selectMenu:Array;
      
      private var _timer:Timer;
      
      public function WarInfoMediator(param1:WarInfoComp)
      {
         super(NAME,param1);
      }
      
      override public function onRegister() : void
      {
         this.comp.addEventListener(MouseEvent.CLICK,this._compMouseEvent);
         this.comp.addEventListener(TextEvent.LINK,this._linkHandler);
         this.comp.autoCheckBox.addEventListener(ButtonEvent.Button_Update,this._autoUpdate);
         this._setTimer();
      }
      
      override public function onRemove() : void
      {
         this.comp.removeEventListener(MouseEvent.CLICK,this._compMouseEvent);
         this.comp.removeEventListener(TextEvent.LINK,this._linkHandler);
         this.comp.autoCheckBox.removeEventListener(ButtonEvent.Button_Update,this._autoUpdate);
         this._killTimer();
         super.onRemove();
      }
      
      override public function listNotificationInterests() : Array
      {
         return [NoticeConst.GROUP_WAR_END,NoticeConst.GROUP_WAR_QUIT,NoticeConst.STAGE_RESIZE];
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         this._noteName = param1.getName();
         this._noteBody = param1.getBody();
         switch(this._noteName)
         {
            case NoticeConst.ROLE_LEVEL_CHANGE:
               this.comp.setInspireTip(0,StringUtil.substitute(Globalization.getString(GL.ENCOURAGE_EXP_TIP),this._dataProxy.infoVO.encourageNeedEexperience * MainData.getInstance().groupData.roleModle.level));
               break;
            case NoticeConst.GROUP_WAR_END:
               this._battleEnd();
               break;
            case NoticeConst.GROUP_WAR_QUIT:
               this._quit();
               break;
            case NoticeConst.STAGE_RESIZE:
               this.comp.layout();
         }
      }
      
      private function _compMouseEvent(param1:MouseEvent) : void
      {
         var btn:Sprite = null;
         var gold:int = 0;
         var event:MouseEvent = param1;
         if(this._selectMenu)
         {
            MenuInfo.show(this.comp.mouseX,this.comp.mouseY,this._selectMenu[0],[1,2,3,4],this._selectMenu[1]);
            this._selectMenu = null;
         }
         else if(event.target is Sprite)
         {
            btn = event.target as Sprite;
            switch(event.type)
            {
               case MouseEvent.CLICK:
                  switch(btn.name)
                  {
                     case TextureName.BTN_CD:
                        gold = this._dataProxy.infoVO.joinCDGold + this._dataProxy.infoVO.joinCDGoldIncrease * this._dataProxy.infoVO.removeJoinCd;
                        if(MainData.getInstance().userData.gold_num < gold)
                        {
                           sendNotification(NoticeConst.POP_TEXT_TIPS,{
                              "text":Globalization.getString(GL.GOLD_NO),
                              "textFormat":TextFormatLib.format_0x00FF00_14px,
                              "runTime":0.5,
                              "delay":3,
                              "queue":true,
                              "offsetY":-5
                           });
                        }
                        else
                        {
                           this._confirmSwitchPOP(function():void
                           {
                              _serviceProxy.removeJoinCD();
                           },this.comp,NoticeConst.GROUP_WAR_REMOVE_JOIN_CD_OK,StringUtil.substitute(Globalization.getString(GL.REMOVE_JOIN_CD),gold),this._dataProxy.infoVO.confirmNode);
                        }
                        break;
                     case TextureName.BTN_EXP_INSPIRE:
                        if(this._dataProxy.userVO.attackLevel == this._dataProxy.infoVO.levelLimit && this._dataProxy.userVO.defendLevel == this._dataProxy.infoVO.levelLimit)
                        {
                           sendNotification(NoticeConst.POP_TEXT_TIPS,{
                              "text":Globalization.getString(GL.ENCOURAGE_FAIL_LIMIT),
                              "textFormat":TextFormatLib.format_0x00FF00_14px,
                              "runTime":0.5,
                              "delay":3,
                              "queue":true,
                              "offsetY":-5
                           });
                        }
                        else if(MainData.getInstance().userData.experience_num < this._dataProxy.infoVO.encourageNeedEexperience * MainData.getInstance().groupData.roleModle.level)
                        {
                           sendNotification(NoticeConst.POP_TEXT_TIPS,{
                              "text":Globalization.getString(GL.ENCOURAGE_FAIL_EXP_NO),
                              "textFormat":TextFormatLib.format_0x00FF00_14px,
                              "runTime":0.5,
                              "delay":3,
                              "queue":true,
                              "offsetY":-5
                           });
                        }
                        else
                        {
                           this._serviceProxy.inspire(false);
                        }
                        break;
                     case TextureName.BTN_GOLD_INSPIRE:
                        if(this._dataProxy.userVO.attackLevel == this._dataProxy.infoVO.levelLimit && this._dataProxy.userVO.defendLevel == this._dataProxy.infoVO.levelLimit)
                        {
                           sendNotification(NoticeConst.POP_TEXT_TIPS,{
                              "text":Globalization.getString(GL.ENCOURAGE_FAIL_LIMIT),
                              "textFormat":TextFormatLib.format_0x00FF00_14px,
                              "runTime":0.5,
                              "delay":3,
                              "queue":true,
                              "offsetY":-5
                           });
                        }
                        else if(MainData.getInstance().userData.gold_num < this._dataProxy.infoVO.encourageNeedGold)
                        {
                           sendNotification(NoticeConst.POP_TEXT_TIPS,{
                              "text":Globalization.getString(GL.ENCOURAGE_FAIL_GOLD_NO),
                              "textFormat":TextFormatLib.format_0x00FF00_14px,
                              "runTime":0.5,
                              "delay":3,
                              "queue":true,
                              "offsetY":-5
                           });
                        }
                        else
                        {
                           this._serviceProxy.inspire(true);
                        }
                        break;
                     case WarInfoComp.AUTO_CHECK_BOX:
                        if(!this.comp.auto.mouseChildren)
                        {
                           sendNotification(NoticeConst.POP_TEXT_TIPS,{
                              "text":StringUtil.substitute(GL.AUTO_VIP,this._dataProxy.infoVO.autoNeedVip),
                              "textFormat":TextFormatLib.format_0x00FF00_14px,
                              "runTime":0.5,
                              "delay":3,
                              "queue":true,
                              "offsetY":-5
                           });
                        }
                        break;
                     case TextureName.BTN_PARTNER:
                        this._openModuleHandler(ModuleName.module_role_heroesPannel);
                        break;
                     case TextureName.BTN_FORMATION:
                        this._openModuleHandler(ModuleName.module_Formation);
                        break;
                     case TextureName.BTN_BACK:
                        PopUpCenter.confirmWin(Globalization.getString(GL.QUIT),this._quit,null,0,true);
                  }
            }
         }
      }
      
      private function _linkHandler(param1:TextEvent) : void
      {
         var _loc2_:Array = param1.text.split(TextStyle.CHAR_UNDERLINE);
         if(_loc2_[0] == ReportComp.PLAYBACK)
         {
            sendNotification(NoticeConst.CS_PLAY_BATTLE_RECORD,_loc2_[1]);
         }
         else if(_loc2_[0] == ReportComp.UID)
         {
            this._selectMenu = [_loc2_[1],_loc2_[2]];
         }
      }
      
      private function _autoUpdate(param1:Event) : void
      {
         GroupWarData.auto = this.comp.autoCheckBox.isCheck;
         sendNotification(NoticeConst.GROUP_WAR_AOTU,this.comp.autoCheckBox.isCheck);
         if(this._dataProxy.infoVO.myState != 1)
         {
            this.comp.sceneBTN.btnEnabled(!this.comp.autoCheckBox.isCheck,0);
         }
         this._dataProxy.infoVO.autoCD = this._dataProxy.infoVO.aotuCDTime;
      }
      
      private function _openModuleHandler(param1:String) : void
      {
         var _loc2_:ModuleParams = new ModuleParams(param1);
         if(PopUpCenter.containsWin(param1))
         {
            _loc2_.action = ModuleParams.act_Close;
         }
         else
         {
            _loc2_.action = ModuleParams.act_Open;
         }
         sendNotification(NoticeConst.HANDLE_MODULE,_loc2_);
      }
      
      private function _timerHandler(param1:TimerEvent) : void
      {
         var _loc3_:Number = NaN;
         var _loc4_:Number = NaN;
         var _loc5_:Number = NaN;
         var _loc2_:Number = TimeManager.getInstance().getTime();
         if(this._dataProxy.infoVO.endCD[1])
         {
            this.comp.freshenTime(0,_loc2_,this._dataProxy.infoVO.endCD[0],this._dataProxy.infoVO.endCD[1],true,Globalization.getString(GL.WAIT));
         }
         if(this._dataProxy.infoVO.joinCD[1])
         {
            _loc3_ = TimeManager.setTimezoneOffset(_loc2_).time;
            _loc4_ = TimeManager.setTimezoneOffset(this._dataProxy.infoVO.joinCD[0]).time;
            _loc5_ = TimeManager.setTimezoneOffset(this._dataProxy.infoVO.joinCD[1]).time;
            this.comp.freshenTime(1,_loc3_,_loc4_,_loc5_,true);
            if(_loc5_ < _loc3_)
            {
               sendNotification(NoticeConst.GROUP_WAR_REMOVE_JOIN_CD_OK);
            }
         }
         if(this._dataProxy.infoVO.startCD[1])
         {
            this.comp.freshenTime(2,_loc2_,this._dataProxy.infoVO.startCD[0],this._dataProxy.infoVO.startCD[1],true);
            if(this._dataProxy.infoVO.startCD[1] < _loc2_)
            {
               this._dataProxy.infoVO.startCD[1] = 0;
               this.comp.removeStartCD();
               this._dataProxy.infoVO.endCD[0] = TimeManager.getInstance().getTime();
               this._dataProxy.infoVO.endCD[1] = this._dataProxy.infoVO.endTime;
               sendNotification(NoticeConst.GROUP_WAR_PORTAL_STATE,"");
            }
         }
         if(this._dataProxy.infoVO.readyJoinCD[1])
         {
            this.comp.freshenTime(3,_loc2_,this._dataProxy.infoVO.readyJoinCD[0],this._dataProxy.infoVO.readyJoinCD[1],true);
            if(this._dataProxy.infoVO.readyJoinCD[1] < _loc2_)
            {
               this._dataProxy.infoVO.readyJoinCD[1] = 0;
               this.comp.countdownLabel[3].text = "";
               sendNotification(NoticeConst.GROUP_WAR_MY_STATE,[0,"",0]);
            }
         }
         if(this._dataProxy.infoVO.encourageCD[1])
         {
            this.comp.freshenTime(4,_loc2_,this._dataProxy.infoVO.encourageCD[0],this._dataProxy.infoVO.encourageCD[1],true);
            if(this._dataProxy.infoVO.encourageCD[1] < _loc2_)
            {
               this._dataProxy.infoVO.encourageCD[1] = 0;
               this.comp.countdownLabel[4].text = "";
               this.comp.setInspireEXPEnabled(true);
            }
         }
         if(this.comp.autoCheckBox.isCheck && this._dataProxy.infoVO.myState == 0 && this._dataProxy.infoVO.startCD[1] == 0)
         {
            if(this._dataProxy.infoVO.autoCD < 0)
            {
               this._dataProxy.infoVO.autoCD = this._dataProxy.infoVO.aotuCDTime;
               sendNotification(NoticeConst.GROUP_WAR_AOTU_PORTAL,this._dataProxy.infoVO.autoType);
            }
            else
            {
               --this._dataProxy.infoVO.autoCD;
            }
         }
      }
      
      private function _timerCompleteHandler(param1:TimerEvent) : void
      {
         this._killTimer();
         if(this._dataProxy.infoVO.roundEnd)
         {
            GroupWarData.auto = false;
         }
         else if(GroupWarData.auto)
         {
            GroupWarData.enter();
         }
         sendNotification(NoticeConst.GROUP_WAR_QUIT);
      }
      
      private function _setTimer() : void
      {
         if(this._timer == null)
         {
            this._timer = new Timer(1000);
            this._timer.addEventListener(TimerEvent.TIMER,this._timerHandler);
            this._timer.addEventListener(TimerEvent.TIMER_COMPLETE,this._timerCompleteHandler);
            this._timer.start();
         }
      }
      
      private function _killTimer() : void
      {
         if(this._timer)
         {
            this._timer.reset();
            this._timer.removeEventListener(TimerEvent.TIMER,this._timerHandler);
            this._timer.removeEventListener(TimerEvent.TIMER_COMPLETE,this._timerCompleteHandler);
            this._timer = null;
         }
      }
      
      private function _confirmSwitchPOP(param1:Function, param2:Sprite, param3:String, param4:String, param5:int = 0) : void
      {
         var pop:ConfirmSwitchShowWindow = null;
         var dt:Array = null;
         var callback:Function = param1;
         var par:Sprite = param2;
         var unique:String = param3;
         var content:String = param4;
         var node:int = param5;
         if(Boolean(node) && Boolean(MainData.getInstance().closeGoldNoticeData.isCloseGoldNotice(node)) || GroupWarData.getNotConfirm(unique))
         {
            callback();
         }
         else
         {
            pop = PopUpCenter.getWinByName(par.name + PopUpCenter.CONFIRM_SWITCH_SHOW_WINDOW + unique) as ConfirmSwitchShowWindow;
            if(Boolean(node) && Boolean(pop))
            {
               pop.cbAlertAgain.isCheck = MainData.getInstance().closeGoldNoticeData.isCloseGoldNotice(node);
            }
            pop = PopUpCenter.confirmSwitchShowWin(par,unique,content + TextStyle.CHAR_RETURN_WRAP,callback,null,0,true);
            if(node)
            {
               (pop.cbAlertAgain as SwitchButton).addEventListener(ButtonEvent.Button_Update,function():void
               {
                  dt = MainData.getInstance().closeGoldNoticeData.setCloseGoldNotic(node,(pop.cbAlertAgain as SwitchButton).isCheck);
                  sendNotification(NoticeConst.CS_SET_COSTNOTICE,dt);
               });
            }
            else
            {
               (pop.cbAlertAgain as SwitchButton).addEventListener(ButtonEvent.Button_Update,function():void
               {
                  if(!pop.isAlertAgain)
                  {
                     GroupWarData.notConfirm[GroupWarData.notConfirm.length] = unique;
                  }
               });
               if(!pop.isAlertAgain)
               {
                  callback();
               }
            }
         }
      }
      
      private function _battleEnd() : void
      {
         this._dataProxy.infoVO.endCD[1] = 0;
         this.comp.countdownLabel[0].text = Globalization.getString(GL.END);
         this._timer.reset();
         this._timer.removeEventListener(TimerEvent.TIMER,this._timerHandler);
         if(this.comp.autoCheckBox.isCheck)
         {
            this._timer.delay = this._dataProxy.infoVO.restTime;
         }
         else
         {
            this._timer.delay = this._dataProxy.infoVO.restTime - 30000;
         }
         this._timer.repeatCount = 1;
         this._timer.start();
      }
      
      private function _quit() : void
      {
         GameScene.closeScene(this._dataProxy.infoVO.gameSceneID);
      }
      
      private function get _dataProxy() : DataProxy
      {
         return facade.retrieveProxy(DataProxy.NAME) as DataProxy;
      }
      
      private function get _serviceProxy() : ServiceProxy
      {
         return facade.retrieveProxy(ServiceProxy.NAME) as ServiceProxy;
      }
      
      public function get comp() : WarInfoComp
      {
         return viewComponent as WarInfoComp;
      }
   }
}

