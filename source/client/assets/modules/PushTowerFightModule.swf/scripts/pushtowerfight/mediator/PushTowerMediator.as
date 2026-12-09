package pushtowerfight.mediator
{
   import flash.display.MovieClip;
   import flash.display.Sprite;
   import flash.events.Event;
   import flash.events.MouseEvent;
   import flash.events.TimerEvent;
   import flash.utils.Timer;
   import game.core.scene.GameScene;
   import game.data.MainData;
   import game.data.PirateMediator;
   import game.data.groupwar.GroupWarData;
   import game.manager.XmlManager;
   import game.mvc.NoticeConst;
   import game.mvc.module.ModuleName;
   import game.mvc.module.ModuleParams;
   import mmo.ext.filter.FilterLib;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.control.PopUpCenter;
   import mmo.ui.control.UISprite;
   import mmo.ui.control.button.SwitchButton;
   import mmo.ui.control.window.ConfirmSwitchShowWindow;
   import mmo.ui.event.ButtonEvent;
   import mx.utils.StringUtil;
   import org.puremvc.as3.interfaces.IMediator;
   import org.puremvc.as3.interfaces.INotification;
   import pushtowerfight.model.DataProxy;
   import pushtowerfight.model.ServiceProxy;
   import pushtowerfight.model.vo.DataVO;
   import pushtowerfight.model.vo.LevelVO;
   import pushtowerfight.utils.GL;
   import pushtowerfight.view.BigLevelTip;
   import pushtowerfight.view.BuyTimesComp;
   import pushtowerfight.view.LevelCharacterTip;
   import pushtowerfight.view.PushTowerScene;
   import pushtowerfight.view.StartTipWindow;
   import util.Globalization;
   import util.TextStyle;
   import util.time.TimeManager;
   
   public class PushTowerMediator extends PirateMediator implements IMediator
   {
      
      public static const NAME:String = "pushtowerfight.mediator.PushTowerMediator";
      
      private var _noteName:String;
      
      private var _noteBody:Object;
      
      private var _dataProxy:DataProxy;
      
      public var bigTowerTip:BigLevelTip;
      
      private var _serviceProxy:ServiceProxy;
      
      private var tipLevel:LevelCharacterTip;
      
      private var ui:UISprite;
      
      private var _timer:Timer;
      
      public function PushTowerMediator(param1:PushTowerScene)
      {
         super(NAME,param1);
         this.tipLevel = new LevelCharacterTip();
         this.comp.sp.addEventListener(MouseEvent.ROLL_OVER,this.spOverHandler);
         this.comp.sp.addEventListener(MouseEvent.ROLL_OUT,this.spOutHandler);
      }
      
      private function spOutHandler(param1:MouseEvent) : void
      {
         this.tipLevel.visible = false;
      }
      
      private function spOverHandler(param1:MouseEvent) : void
      {
         var nextXml:XML;
         var xml:XML = null;
         var event:MouseEvent = param1;
         this.tipLevel.visible = true;
         this.tipLevel.x = this.comp.levelTxt.x;
         this.tipLevel.y = this.comp.levelTxt.y + 20;
         this.comp.addChild(this.tipLevel);
         if(this._dataProxy.dataVO.fightLevel != 1)
         {
            this.tipLevel.lifeTxt.visible = true;
            this.tipLevel.phyAttackTxt.visible = true;
            this.tipLevel.phyDefenceTxt.visible = true;
            this.tipLevel.killAttackTxt.visible = true;
            this.tipLevel.killDefenceTxt.visible = true;
            this.tipLevel.magicAttackTxt.visible = true;
            this.tipLevel.magicDefenceTxt.visible = true;
            xml = XmlManager.tuitu_fightLevel.children().(@level == _dataProxy.dataVO.fightLevel)[0];
            this.tipLevel.lifeTxt.text = StringUtil.substitute(Globalization.getString("PushTowerFightTuituPan.40"),xml.@life);
            this.tipLevel.phyAttackTxt.text = StringUtil.substitute(Globalization.getString("PushTowerFightTuituPan.41"),xml.@phyAtt);
            this.tipLevel.phyDefenceTxt.text = StringUtil.substitute(Globalization.getString("PushTowerFightTuituPan.42"),xml.@phyDef);
            this.tipLevel.killAttackTxt.text = StringUtil.substitute(Globalization.getString("PushTowerFightTuituPan.43"),xml.@kilAtt);
            this.tipLevel.killDefenceTxt.text = StringUtil.substitute(Globalization.getString("PushTowerFightTuituPan.44"),xml.@kiDef);
            this.tipLevel.magicAttackTxt.text = StringUtil.substitute(Globalization.getString("PushTowerFightTuituPan.45"),xml.@migAtt);
            this.tipLevel.magicDefenceTxt.text = StringUtil.substitute(Globalization.getString("PushTowerFightTuituPan.46"),xml.@migDef);
         }
         else
         {
            this.tipLevel.lifeTxt.visible = false;
            this.tipLevel.phyAttackTxt.visible = false;
            this.tipLevel.phyDefenceTxt.visible = false;
            this.tipLevel.killAttackTxt.text = Globalization.getString("towerfight.50");
            this.tipLevel.killDefenceTxt.visible = false;
            this.tipLevel.magicAttackTxt.visible = false;
            this.tipLevel.magicDefenceTxt.visible = false;
         }
         nextXml = XmlManager.tuitu_fightLevel.children().(@level == _dataProxy.dataVO.fightLevel + 1)[0];
         if(nextXml)
         {
            this.tipLevel.nextlifeTxt.visible = true;
            this.tipLevel.nextphyAttackTxt.visible = true;
            this.tipLevel.nextphyDefenceTxt.visible = true;
            this.tipLevel.nextkillAttackTxt.visible = true;
            this.tipLevel.nextkillDefenceTxt.visible = true;
            this.tipLevel.nextmagicAttackTxt.visible = true;
            this.tipLevel.nextmagicDefenceTxt.visible = true;
            this.tipLevel.nextlifeTxt.text = StringUtil.substitute(Globalization.getString("PushTowerFightTuituPan.40"),nextXml.@life);
            this.tipLevel.nextphyAttackTxt.text = StringUtil.substitute(Globalization.getString("PushTowerFightTuituPan.41"),nextXml.@phyAtt);
            this.tipLevel.nextphyDefenceTxt.text = StringUtil.substitute(Globalization.getString("PushTowerFightTuituPan.42"),nextXml.@phyDef);
            this.tipLevel.nextkillAttackTxt.text = StringUtil.substitute(Globalization.getString("PushTowerFightTuituPan.43"),nextXml.@kilAtt);
            this.tipLevel.nextkillDefenceTxt.text = StringUtil.substitute(Globalization.getString("PushTowerFightTuituPan.44"),nextXml.@kiDef);
            this.tipLevel.nextmagicAttackTxt.text = StringUtil.substitute(Globalization.getString("PushTowerFightTuituPan.45"),nextXml.@migAtt);
            this.tipLevel.nextmagicDefenceTxt.text = StringUtil.substitute(Globalization.getString("PushTowerFightTuituPan.46"),nextXml.@migDef);
         }
         else
         {
            this.tipLevel.nextlifeTxt.visible = false;
            this.tipLevel.nextphyAttackTxt.visible = false;
            this.tipLevel.nextphyDefenceTxt.visible = false;
            this.tipLevel.nextkillAttackTxt.text = Globalization.getString("PushTowerFightTuituPan.47");
            this.tipLevel.nextkillDefenceTxt.visible = false;
            this.tipLevel.nextmagicAttackTxt.visible = false;
            this.tipLevel.nextmagicDefenceTxt.visible = false;
         }
      }
      
      override protected function dataSource() : Array
      {
         return [MainData.getInstance().userData,MainData.getInstance().groupData];
      }
      
      override public function onRegister() : void
      {
         this._dataProxy = facade.retrieveProxy(DataProxy.NAME) as DataProxy;
         this._serviceProxy = facade.retrieveProxy(ServiceProxy.NAME) as ServiceProxy;
         checkDataAvialable(function():void
         {
            _dataProxy.dataCommonReady();
         });
      }
      
      override public function onRemove() : void
      {
         this._killTimer();
         if(this.comp.buyTimes)
         {
            this.comp.buyTimes.removeEventListener(MouseEvent.CLICK,this._compMouseEvent);
            this.comp.buyTimes.input.removeEventListener(Event.CHANGE,this._numfocusOutHandler);
         }
         this.comp.removeEventListener(MouseEvent.CLICK,this._compMouseEvent);
         super.onRemove();
      }
      
      override public function listNotificationInterests() : Array
      {
         return [NoticeConst.STAGE_RESIZE,NoticeConst.MUTEX_IS_LIVE_FALSE_SCENE_DATA_READY,NoticeConst.PUSH_TOWER_CHALLENGE,NoticeConst.PUSH_TOWER_FAIL_TIMES,NoticeConst.BATTLE_PLAY_END_INFO];
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         var _loc2_:DataVO = null;
         this._noteName = param1.getName();
         this._noteBody = param1.getBody();
         switch(this._noteName)
         {
            case NoticeConst.STAGE_RESIZE:
               this.comp.layout();
               break;
            case NoticeConst.MUTEX_IS_LIVE_FALSE_SCENE_DATA_READY:
               this.countBigNum();
               this.comp.viewReword.prizeUI.setPrizeItem(this._dataProxy.dataVO.rewards);
               this.comp.buyTimes.addEventListener(MouseEvent.CLICK,this._compMouseEvent);
               this.comp.buyTimes.input.addEventListener(Event.CHANGE,this._numfocusOutHandler);
               this.comp.addEventListener(MouseEvent.CLICK,this._compMouseEvent);
               this._setTimer();
               break;
            case NoticeConst.PUSH_TOWER_CHALLENGE:
               this.countBigNum();
            case NoticeConst.PUSH_TOWER_FAIL_TIMES:
               _loc2_ = this._dataProxy.dataVO;
               this.comp.loseNum.text = String(_loc2_.remainingFail);
               break;
            case NoticeConst.BATTLE_PLAY_END_INFO:
               _loc2_ = this._dataProxy.dataVO;
               if(!_loc2_.isSucces)
               {
                  sendNotification(NoticeConst.HANDLE_MODULE,new ModuleParams(ModuleName.MODULE_PUSHCOPY_MONSTER_INFO,ModuleParams.act_Open,null,true,true));
               }
         }
      }
      
      private function _numfocusOutHandler(param1:Event) : void
      {
         var _loc2_:int = this._dataProxy.actualBuyFailTimes(int(this.comp.buyTimes.input.text));
         this.comp.buyTimes.setData(_loc2_,this._dataProxy.buyFailTimesNeedGold(_loc2_),this._dataProxy.dataVO.buyFailTimesCan);
      }
      
      public function countBigNum() : void
      {
         var _loc2_:StartTipWindow = null;
         var _loc3_:int = 0;
         var _loc1_:DataVO = this._dataProxy.dataVO;
         if(_loc1_.firstIn)
         {
            _loc2_ = new StartTipWindow();
            PopUpCenter.addPopUp(StartTipWindow.NAME,_loc2_,true,true);
         }
         if(_loc1_.bigIndexPlaying == -1)
         {
            this.currentBig(_loc1_.bigIDOder.length - 1);
         }
         else
         {
            this.currentBig(_loc1_.bigIndexPlaying);
         }
         this.comp.levelTxt.text = String(_loc1_.fightLevel);
         this.comp.loseNum.text = String(_loc1_.remainingFail);
         if(_loc1_.currentFightLevelExp == 0)
         {
            this.comp.maskUI.visible = false;
            this.comp.expTxt.text = StringUtil.substitute("{0}/{1}",_loc1_.currentFightLevelExp,_loc1_.nextFightLevelExp);
         }
         else
         {
            if(this.ui)
            {
               this.comp.sp.removeChild(this.ui);
            }
            this.comp.maskUI.visible = true;
            _loc3_ = 168 * (_loc1_.currentFightLevelExp / _loc1_.nextFightLevelExp);
            this.ui = new UISprite();
            this.ui.graphics.beginFill(16777215,1);
            this.ui.graphics.drawRect(0,0,_loc3_,10);
            this.ui.graphics.endFill();
            this.ui.x = this.comp.maskUI.x;
            this.ui.y = this.comp.maskUI.y;
            this.comp.maskUI.mask = this.ui;
            this.comp.sp.addChild(this.ui);
            this.comp.expTxt.text = StringUtil.substitute("{0}/{1}",_loc1_.currentFightLevelExp,_loc1_.nextFightLevelExp);
         }
      }
      
      public function currentBig(param1:int) : void
      {
         var _loc2_:DataVO = this._dataProxy.dataVO;
         var _loc3_:LevelVO = _loc2_.levels[String(_loc2_.bigIDOder[param1])] as LevelVO;
         sendNotification(NoticeConst.PUSH_TOWER_SMALL_DATA,{
            "dataVo":_loc2_,
            "levelVo":_loc3_
         });
         var _loc4_:int = 0;
         while(_loc4_ < this.comp.bigView.bigArray.length)
         {
            if(_loc4_ == param1)
            {
               MovieClip(this.comp.bigView.bigArray[_loc4_]).visible = true;
            }
            else
            {
               MovieClip(this.comp.bigView.bigArray[_loc4_]).visible = false;
            }
            _loc4_++;
         }
         var _loc5_:int = 0;
         while(_loc5_ < _loc2_.bigIDOder.length)
         {
            if(this.comp.bigView.bigArray[param1])
            {
               if(_loc2_.bigIndexPlaying == -1)
               {
                  this.comp.bigView.towerLevelArray[_loc5_].filters = [];
                  this.comp.bigView.bigArray[param1]["small" + (1 + _loc5_)].filters = [];
                  this.comp.bigView.bigArray[param1]["small" + (1 + _loc5_)].mouseEnabled = true;
                  this.comp.bigView.bigArray[param1]["small" + (1 + _loc5_)].addEventListener(MouseEvent.CLICK,this.onBigTowerClick);
                  this.comp.bigView.bigArray[param1]["small" + (1 + _loc5_)].addEventListener(MouseEvent.ROLL_OVER,this.onBigTowerOver);
                  this.comp.bigView.bigArray[param1]["small" + (1 + _loc5_)].addEventListener(MouseEvent.ROLL_OUT,this.onBigTowerOut);
               }
               else if(_loc5_ <= _loc2_.bigIndexPlaying)
               {
                  this.comp.bigView.towerLevelArray[_loc5_].filters = [];
                  this.comp.bigView.bigArray[param1]["small" + (1 + _loc5_)].filters = [];
                  this.comp.bigView.bigArray[param1]["small" + (1 + _loc5_)].mouseEnabled = true;
                  this.comp.bigView.bigArray[param1]["small" + (1 + _loc5_)].addEventListener(MouseEvent.CLICK,this.onBigTowerClick);
                  this.comp.bigView.bigArray[param1]["small" + (1 + _loc5_)].addEventListener(MouseEvent.ROLL_OVER,this.onBigTowerOver);
                  this.comp.bigView.bigArray[param1]["small" + (1 + _loc5_)].addEventListener(MouseEvent.ROLL_OUT,this.onBigTowerOut);
                  this.comp.bigView.bigArray[param1]["small" + (param1 + 1)].filters = [FilterLib.glow_Ora];
               }
               else
               {
                  this.comp.bigView.bigArray[param1]["small" + (1 + _loc5_)].filters = [FilterLib.enbaleFilter];
                  this.comp.bigView.bigArray[param1]["small" + (1 + _loc5_)].mouseEnabled = false;
                  this.comp.bigView.towerLevelArray[_loc5_].filters = [FilterLib.enbaleFilter];
               }
            }
            _loc5_++;
         }
         if(this.bigTowerTip)
         {
            this.comp.removeChild(this.bigTowerTip);
         }
         this.bigTowerTip = new BigLevelTip();
         this.bigTowerTip.visible = false;
         this.comp.addChild(this.bigTowerTip);
      }
      
      private function onBigTowerOut(param1:MouseEvent) : void
      {
         this.bigTowerTip.visible = false;
      }
      
      private function onBigTowerOver(param1:MouseEvent) : void
      {
         var _loc2_:int = int(String(param1.currentTarget.name).replace("small",""));
         var _loc3_:String = String(XmlManager.getXml("tuitu_big").elements()[_loc2_ - 1].@des);
         this.bigTowerTip.visible = true;
         this.bigTowerTip.txt.text = _loc3_;
         this.bigTowerTip.x = 240;
         this.bigTowerTip.y = 150 + 70 * (_loc2_ - 1);
         this.bigTowerTip.textBg.height = this.bigTowerTip.txt.height + 10;
      }
      
      private function onBigTowerClick(param1:MouseEvent) : void
      {
         var _loc2_:int = int(String(param1.currentTarget.name).replace("small",""));
         this.currentBig(_loc2_ - 1);
      }
      
      private function _compMouseEvent(param1:MouseEvent) : void
      {
         var _loc2_:Sprite = null;
         var _loc3_:Array = null;
         var _loc4_:String = null;
         var _loc5_:int = 0;
         if(param1.target is Sprite)
         {
            _loc2_ = param1.target as Sprite;
            _loc3_ = _loc2_.name.split(TextStyle.CHAR_UNDERLINE);
            switch(param1.type)
            {
               case MouseEvent.CLICK:
                  switch(_loc3_[0])
                  {
                     case PushTowerScene.BTN_VIEW_REWORD:
                        this.comp.openViewReword(this._dataProxy.dataVO.myTop[0],this._dataProxy.myRewardIndex());
                        break;
                     case PushTowerScene.BTN_BUY_TIMES:
                        if(TimeManager.getInstance().getTime() < this._dataProxy.dataVO.endTimeFight)
                        {
                           _loc5_ = this._dataProxy.dataVO.buyFailTimesCan;
                           if(_loc5_ < 1)
                           {
                              sendNotification(NoticeConst.POP_TEXT_TIPS,{
                                 "text":GL.TIP_NO_CAN_BUY_TIMES_NO_TIMES,
                                 "textFormat":TextFormatLib.format_0x00FF00_14px
                              });
                           }
                           else
                           {
                              this.comp.openBuyTimes(this._dataProxy.actualBuyFailTimes(1),this._dataProxy.buyFailTimesNeedGold(1),_loc5_);
                           }
                        }
                        else
                        {
                           sendNotification(NoticeConst.POP_TEXT_TIPS,{
                              "text":Globalization.getString("Holiday.4"),
                              "textFormat":TextFormatLib.format_0x00FF00_14px
                           });
                        }
                        break;
                     case BuyTimesComp.BTN_CONFIRM:
                        if(this._dataProxy.dataVO.buyFailTimesNeedGold > MainData.getInstance().userData.gold_num)
                        {
                           sendNotification(NoticeConst.POP_TEXT_TIPS,{
                              "text":GL.NO_ENOUGH_GOLD,
                              "textFormat":TextFormatLib.format_0x00FF00_14px
                           });
                        }
                        else
                        {
                           this._serviceProxy.buyFailCount(this._dataProxy.dataVO.actualBuyFailTimes);
                        }
                        (_loc2_.parent as BuyTimesComp).close();
                        break;
                     case BuyTimesComp.BTN_CANCEL:
                        (_loc2_.parent as BuyTimesComp).close();
                        break;
                     case BuyTimesComp.BTN_MAX:
                        _loc5_ = this._dataProxy.actualBuyFailTimes(this._dataProxy.dataVO.buyFailTimesCan);
                        this.comp.buyTimes.setData(_loc5_,this._dataProxy.buyFailTimesNeedGold(_loc5_),this._dataProxy.dataVO.buyFailTimesCan);
                  }
            }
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
         if(Boolean(node) && Boolean(MainData.getInstance().closeGoldNoticeData.isCloseGoldNotice(node)) || Boolean(GroupWarData.getNotConfirm(unique)))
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
      
      private function _timerHandler(param1:TimerEvent) : void
      {
         this._timeRun();
      }
      
      private function _timeRun() : void
      {
         var _loc1_:Number = Number(TimeManager.getInstance().getTime());
         if(_loc1_ > this._dataProxy.dataVO.endTimeEvent)
         {
            GameScene.closeScene(GameScene.TOWER_FIGHT_STAGE);
         }
         else if(_loc1_ > this._dataProxy.dataVO.dataRefreshTime)
         {
            ++this._dataProxy.dataVO.day;
            this._dataProxy.dataRefreshTime();
            this._serviceProxy.initData();
         }
         else if(this._dataProxy.dataVO.addTimes && _loc1_ > this._dataProxy.dataVO.addTimesTime)
         {
            this._dataProxy.dataVO.addTimes = false;
            this._serviceProxy.initData();
         }
         else if(this._dataProxy.dataVO.addTimes2 && _loc1_ > this._dataProxy.dataVO.addTimesTime2)
         {
            this._dataProxy.dataVO.addTimes2 = false;
            this._serviceProxy.initData();
         }
      }
      
      private function _setTimer() : void
      {
         if(this._timer == null)
         {
            this._timer = new Timer(1000);
            this._timer.addEventListener(TimerEvent.TIMER,this._timerHandler);
            this._timer.start();
            this._timeRun();
         }
      }
      
      private function _killTimer() : void
      {
         if(this._timer)
         {
            this._timer.reset();
            this._timer.removeEventListener(TimerEvent.TIMER,this._timerHandler);
            this._timer = null;
         }
      }
      
      public function get comp() : PushTowerScene
      {
         return viewComponent as PushTowerScene;
      }
   }
}

