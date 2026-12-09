package attackongeneralsfightmodule.mvc.view
{
   import attackongeneralsfightmodule.mvc.model.DataProxy;
   import attackongeneralsfightmodule.mvc.model.ServiceProxy;
   import attackongeneralsfightmodule.mvc.model.vo.RoleVO;
   import attackongeneralsfightmodule.mvc.view.components.AttackOnGeneralsFightComp;
   import attackongeneralsfightmodule.mvc.view.components.FailComp;
   import attackongeneralsfightmodule.mvc.view.components.FightLayerComp;
   import attackongeneralsfightmodule.mvc.view.components.SceneBTNComp;
   import attackongeneralsfightmodule.mvc.view.components.SquadCardComp;
   import attackongeneralsfightmodule.mvc.view.utils.GL;
   import attackongeneralsfightmodule.mvc.view.utils.Texture;
   import flash.display.DisplayObject;
   import flash.display.MovieClip;
   import flash.display.Sprite;
   import flash.events.Event;
   import flash.events.MouseEvent;
   import flash.events.TimerEvent;
   import flash.geom.Point;
   import flash.geom.Rectangle;
   import flash.text.TextFormat;
   import flash.ui.Keyboard;
   import flash.utils.Timer;
   import game.core.scene.GameScene;
   import game.data.MainData;
   import game.data.PirateMediator;
   import game.data.closeNoticeData.CloseNoticeFuncNode;
   import game.data.groupwar.GroupWarData;
   import game.manager.MouseManager;
   import game.mvc.AppFacade;
   import game.mvc.NoticeConst;
   import game.mvc.module.ModuleName;
   import game.mvc.module.ModuleParams;
   import mmo.Core;
   import mmo.ext.color.ColorLib;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.control.PopUpCenter;
   import mmo.ui.control.button.SwitchButton;
   import mmo.ui.control.window.ConfirmSwitchShowWindow;
   import mmo.ui.control.window.ConfirmWindow;
   import mmo.ui.event.ButtonEvent;
   import mx.utils.StringUtil;
   import org.puremvc.as3.interfaces.IMediator;
   import org.puremvc.as3.interfaces.INotification;
   import util.Globalization;
   import util.TextStyle;
   import util.openModule;
   import util.time.TimeManager;
   
   public class AttackOnGeneralsFightMediator extends PirateMediator implements IMediator
   {
      
      public static const NAME:String = "attackongeneralsfightmodule.mvc.view.AttackOnGeneralsFightMediator";
      
      private var _noteName:String;
      
      private var _noteBody:Object;
      
      private var _dataProxy:DataProxy;
      
      private var _serviceProxy:ServiceProxy;
      
      private var _goldPOP:ConfirmSwitchShowWindow;
      
      private var _quitPOP:ConfirmWindow;
      
      private var _timer:Timer;
      
      public function AttackOnGeneralsFightMediator(param1:AttackOnGeneralsFightComp)
      {
         super(NAME,param1);
      }
      
      override public function onRegister() : void
      {
         this._dataProxy = facade.retrieveProxy(DataProxy.NAME) as DataProxy;
         this._serviceProxy = facade.retrieveProxy(ServiceProxy.NAME) as ServiceProxy;
         this.comp.addEventListener(MouseEvent.CLICK,this._compMouseEvent);
         this.comp.addEventListener(MouseEvent.MOUSE_OVER,this._compMouseEvent);
         this.comp.addEventListener(MouseEvent.MOUSE_OUT,this._compMouseEvent);
         this.comp.addEventListener(MouseEvent.MOUSE_DOWN,this._compMouseEvent);
         this.comp.addEventListener(MouseEvent.MOUSE_UP,this._compMouseEvent);
         Core.stg.addEventListener(Event.ACTIVATE,this._swfGetFocus);
         Core.stg.addEventListener(Event.DEACTIVATE,this._swfLosesFocus);
         this.comp.showHander = this._show;
         super.onRegister();
      }
      
      override public function onRemove() : void
      {
         this._killTimer();
         this._killEventListener();
         super.onRemove();
      }
      
      override public function listNotificationInterests() : Array
      {
         return [NoticeConst.STAGE_RESIZE,NoticeConst.ATTACK_ON_GENERALS_ENTER_FIGHT,NoticeConst.ATTACK_ON_GENERALS_SQUAD,NoticeConst.ATTACK_ON_GENERALS_SQUAD_CD,NoticeConst.ATTACK_ON_GENERALS_REPORT,NoticeConst.ATTACK_ON_GENERALS_SCORE,NoticeConst.ATTACK_ON_GENERALS_HP,NoticeConst.ATTACK_ON_GENERALS_END,NoticeConst.ATTACK_ON_GENERALS_QUIT,NoticeConst.ATTACK_ON_GENERALS_LEAVE,NoticeConst.KEYBOARD];
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         var _loc2_:int = 0;
         var _loc3_:int = 0;
         var _loc4_:SquadCardComp = null;
         var _loc5_:Sprite = null;
         this._noteName = param1.getName();
         this._noteBody = param1.getBody();
         var _loc6_:String = "";
         switch(this._noteName)
         {
            case NoticeConst.STAGE_RESIZE:
               this.comp.layout();
               break;
            case NoticeConst.ATTACK_ON_GENERALS_ENTER_FIGHT:
               this.comp.fightLayer.removeAllRole();
               this._killFail();
               if(this._dataProxy.fightVO.currentLevel.passInfo)
               {
                  _loc6_ += "<font size=\'14\' color=\'#00ff00\'>" + Globalization.getString("townteamfight.6") + "</font>" + this._dataProxy.fightVO.currentLevel.passInfo;
               }
               this.comp.infoLayer.updatePassInfo(_loc6_);
               this.comp.infoLayer.updateName(this._dataProxy.fightVO.members[0].name,this._dataProxy.fightVO.currentLevel.name);
               this.comp.infoLayer.level.text = StringUtil.substitute(GL.LEVEL,this._dataProxy.fightVO.currentLevel.id);
               this.comp.infoLayer.attackerMask(this._dataProxy.fightVO.attackerCurrentHP,this._dataProxy.fightVO.attackerMaxHP);
               this.comp.infoLayer.defenderMask(this._dataProxy.fightVO.defenderCurrentHP,this._dataProxy.fightVO.defenderMaxHP);
               this.comp.fightLayer.roleLayer.addEventListener(Event.ENTER_FRAME,this._enterFrameHandler);
               this._setTimer();
               break;
            case NoticeConst.ATTACK_ON_GENERALS_SQUAD:
               if(this.comp.fightLayer.squadList)
               {
                  this.comp.fightLayer.updateSquadList(this._dataProxy.fightVO.squadIcon,this._noteBody);
               }
               break;
            case NoticeConst.ATTACK_ON_GENERALS_SQUAD_CD:
               _loc4_ = this.comp.fightLayer.squadList.getChildAt(this._noteBody[1]) as SquadCardComp;
               if(this._noteBody[0])
               {
                  _loc4_.cdPlay(this._dataProxy.fightVO.CDTime + 1.5);
               }
               else
               {
                  _loc4_.cd = false;
                  _loc4_.enableCard(true);
               }
               this._closeRoadsAndPortals();
               break;
            case NoticeConst.ATTACK_ON_GENERALS_REPORT:
               this.comp.infoLayer.warRepaly.setRepaly(this._dataProxy.fightVO.reports);
               break;
            case NoticeConst.ATTACK_ON_GENERALS_SCORE:
               if(this.comp.stage)
               {
                  if(this._noteBody is Array)
                  {
                     sendNotification(NoticeConst.POP_TEXT_TIPS,{
                        "text":"+" + this._noteBody[0] + Globalization.getString("Gl.70"),
                        "textFormat":new TextFormat("Verdana",16,65280,true),
                        "point":new Point(this._noteBody[1],this._noteBody[2])
                     });
                  }
                  else
                  {
                     sendNotification(NoticeConst.POP_TEXT_TIPS,{
                        "text":"+" + this._noteBody + Globalization.getString("Gl.70"),
                        "textFormat":new TextFormat("Verdana",16,65280,true),
                        "offsetX":(Core.stgW >> 1) - 40
                     });
                  }
               }
               this.comp.infoLayer.warGrade.setInfo(this._dataProxy.fightVO.members);
               break;
            case NoticeConst.ATTACK_ON_GENERALS_HP:
               if(this._noteBody[1])
               {
                  _loc2_ = this._noteBody[0] - this._dataProxy.fightVO.attackerCurrentHP;
                  if(Boolean(this.comp.stage) && _loc2_ < 0)
                  {
                     sendNotification(NoticeConst.POP_TEXT_TIPS,{
                        "text":_loc2_ + " HP",
                        "textFormat":new TextFormat("Verdana",16,ColorLib.red,true),
                        "offsetX":-((Core.stgW >> 1) - 40)
                     });
                  }
                  this._dataProxy.fightVO.attackerCurrentHP = this._noteBody[0];
                  this.comp.infoLayer.attackerMask(this._dataProxy.fightVO.attackerCurrentHP,this._dataProxy.fightVO.attackerMaxHP);
                  if(this._dataProxy.fightVO.attackerCurrentHP < 4)
                  {
                     this.comp.fightLayer.shake();
                  }
               }
               else if(this._dataProxy.fightVO.currentLevel.blood)
               {
                  this._dataProxy.fightVO.defenderCurrentHP = this._noteBody[0];
                  this.comp.infoLayer.defenderMask(this._dataProxy.fightVO.defenderCurrentHP,this._dataProxy.fightVO.defenderMaxHP);
               }
               break;
            case NoticeConst.ATTACK_ON_GENERALS_END:
               this.comp.fightLayer.mouseChildren = false;
               this.comp.fightLayer.mouseEnabled = false;
               this.comp.infoLayer.warGrade.setInfo(this._dataProxy.fightVO.members);
               this._killTimer();
               this.comp.fightLayer.roleLayer.removeEventListener(Event.ENTER_FRAME,this._enterFrameHandler);
               this._killPOP();
               this.comp.updateCD();
               this.comp.unSetToolTip();
               this._closeRoadsAndPortals();
               this.comp.fightLayer.removeAllRole();
               if(this._noteBody == 1)
               {
                  this.comp.winPlay();
               }
               else if(this._noteBody == 2)
               {
                  this.comp.openFail(this._dataProxy.fightResults(),this._dataProxy.fightVO.canBuyFailTimes,this._dataProxy.fightVO.endFightCD);
                  this.comp.fail.addEventListener(MouseEvent.CLICK,this._compMouseEvent);
               }
               else if(this._noteBody == 3)
               {
                  if(this.comp.stage)
                  {
                     sendNotification(NoticeConst.POP_TEXT_TIPS,{
                        "text":Globalization.getString("AttackOnGenerals.29"),
                        "textFormat":new TextFormat("Verdana",22,65280,true),
                        "offsetY":-100
                     });
                     sendNotification(NoticeConst.POP_TEXT_TIPS,{
                        "text":StringUtil.substitute(GL.GET_SCORE,this._dataProxy.fightVO.totalScore),
                        "textFormat":TextFormatLib.RED_22
                     });
                  }
                  this._quit();
               }
               break;
            case NoticeConst.ATTACK_ON_GENERALS_QUIT:
               this._quit();
               break;
            case NoticeConst.ATTACK_ON_GENERALS_LEAVE:
               if(Boolean(this.comp && this.comp.stage && this._noteBody is Array) && Boolean((this._noteBody as Array).length) && this._noteBody[0] != MainData.getInstance().userData.uid)
               {
                  _loc2_ = int(this._dataProxy.fightVO.membersIndex[String(this._noteBody[0])]);
                  this.comp.infoLayer.warGrade.setInfo(this._dataProxy.fightVO.members,this._noteBody[0]);
                  sendNotification(NoticeConst.POP_TEXT_TIPS,{
                     "text":StringUtil.substitute(Globalization.getString("AttackOnGenerals.34"),this._dataProxy.fightVO.members[_loc2_].name),
                     "textFormat":TextFormatLib.RED_22
                  });
               }
               break;
            case NoticeConst.KEYBOARD:
               if(this._dataProxy.fightVO.fightState)
               {
                  switch(this._noteBody)
                  {
                     case Keyboard.NUMBER_1:
                        _loc3_ = 1;
                        _loc2_ = 0;
                        break;
                     case Keyboard.NUMBER_2:
                        _loc3_ = 1;
                        _loc2_ = 1;
                        break;
                     case Keyboard.NUMBER_3:
                        _loc3_ = 1;
                        _loc2_ = 2;
                        break;
                     case Keyboard.NUMBER_4:
                        _loc3_ = 1;
                        _loc2_ = 3;
                        break;
                     case Keyboard.NUMBER_5:
                        _loc3_ = 1;
                        _loc2_ = 4;
                        break;
                     case Keyboard.Q:
                        _loc3_ = 2;
                        _loc2_ = 0;
                        break;
                     case Keyboard.W:
                        _loc3_ = 2;
                        _loc2_ = 1;
                        break;
                     case Keyboard.E:
                        _loc3_ = 2;
                        _loc2_ = 2;
                        break;
                     case Keyboard.R:
                        _loc3_ = 2;
                        _loc2_ = 3;
                        break;
                     case Keyboard.T:
                        _loc3_ = 2;
                        _loc2_ = 4;
                  }
                  if(_loc3_ == 1 && _loc2_ < this.comp.fightLayer.squadList.numChildren)
                  {
                     _loc4_ = this.comp.fightLayer.squadList.getChildAt(_loc2_) as SquadCardComp;
                     if(!_loc4_.maskUI.visible)
                     {
                        this._selecteSquad(_loc4_);
                     }
                  }
                  else if(_loc3_ == 2 && _loc2_ < this.comp.fightLayer.roads.numChildren && this.comp.fightLayer.roadsAndPortals.visible)
                  {
                     _loc5_ = this.comp.fightLayer.roads.getChildAt(_loc2_) as Sprite;
                     if(_loc5_.visible)
                     {
                        this._selecteRoad(_loc5_,_loc2_);
                     }
                  }
               }
         }
      }
      
      private function _selecteSquad(param1:SquadCardComp) : void
      {
         if(this._dataProxy.fightVO.selectedSquad != -1)
         {
            (this.comp.fightLayer.squadList.getChildAt(this._dataProxy.fightVO.selectedSquad) as SquadCardComp).selected.visible = false;
         }
         this.comp.fightLayer.roadsAndPortals.visible = true;
         param1.selected.visible = true;
         this._dataProxy.fightVO.selectedSquad = param1.id - 1;
         MouseManager.ins.setState(this._dataProxy.fightVO.myBoat);
         this.comp.fightLayer.roleLayer.mouseChildren = false;
         this.comp.fightLayer.roleLayer.mouseEnabled = false;
      }
      
      private function _selecteRoad(param1:Sprite, param2:int = -1) : void
      {
         if(this._dataProxy.fightVO.fightState)
         {
            param1.alpha = 1;
            if(param2 == -1)
            {
               this._serviceProxy.join(this._dataProxy.getTransferID(param1.parent.getChildIndex(param1)));
            }
            else
            {
               this._serviceProxy.join(param2);
            }
            this.comp.fightLayer.squadListCD(this._dataProxy.fightVO.AllCDTime);
         }
      }
      
      private function _compMouseEvent(param1:MouseEvent) : void
      {
         var sp:Sprite = null;
         var w:Number = NaN;
         var h:Number = NaN;
         var gold:int = 0;
         var roleVO:RoleVO = null;
         var event:MouseEvent = param1;
         var display:DisplayObject = event.target as DisplayObject;
         switch(event.type)
         {
            case MouseEvent.CLICK:
               if(Boolean(MouseManager.ins.getState() == MouseManager.state_explosion) && Boolean(display.parent) && display.parent != this.comp.fightLayer.roleLayer)
               {
                  MouseManager.ins.setState(MouseManager.state_none);
                  return;
               }
               if(Boolean(MouseManager.ins.getState() == this._dataProxy.fightVO.myBoat) && Boolean(display.parent) && display.parent.name.indexOf(FightLayerComp.ROADS) == -1)
               {
                  this._closeRoadsAndPortals();
                  return;
               }
               if(event.target is Sprite)
               {
                  sp = event.target as Sprite;
                  if(Boolean(sp.parent) && sp.parent == this.comp.fightLayer.roleLayer)
                  {
                     roleVO = this._dataProxy.fightVO.roleAll[sp.name];
                     if(roleVO)
                     {
                        if(MouseManager.ins.getState() == MouseManager.state_explosion && Boolean(roleVO.type))
                        {
                           if(this._dataProxy.fightVO.killNPCRemain > 0)
                           {
                              this._serviceProxy.kill(0,1,roleVO.id);
                           }
                           else if(this._dataProxy.fightVO.killNPCTimes > 0)
                           {
                              gold = this._dataProxy.killNeedGold();
                              if(MainData.getInstance().userData.gold_num < gold)
                              {
                                 sendNotification(NoticeConst.POP_TEXT_TIPS,{
                                    "text":GL.NO_ENOUGH_GOLD,
                                    "textFormat":TextFormatLib.format_0x00FF00_14px
                                 });
                              }
                              else
                              {
                                 this._confirmSwitchPOP(function():void
                                 {
                                    _serviceProxy.kill(gold,1,roleVO.id);
                                 },this.comp,NAME,StringUtil.substitute(GL.CONFIRM_KILL,gold),CloseNoticeFuncNode.NODE_ATTACK_ON_GENERALS_KILL);
                              }
                           }
                           else
                           {
                              sendNotification(NoticeConst.POP_TEXT_TIPS,{
                                 "text":GL.TIMES_NO,
                                 "textFormat":TextFormatLib.format_0x00FF00_14px
                              });
                           }
                        }
                     }
                  }
                  else if(sp.buttonMode)
                  {
                     switch(sp.name)
                     {
                        case FightLayerComp.BTN_KILL_ALL:
                           if(this._dataProxy.fightVO.killAllNPCRemain > 0)
                           {
                              this._serviceProxy.kill(0,3);
                           }
                           else if(this._dataProxy.fightVO.killAllNPCTimes > 0)
                           {
                              gold = this._dataProxy.killAllNeedGold();
                              if(MainData.getInstance().userData.gold_num < gold)
                              {
                                 sendNotification(NoticeConst.POP_TEXT_TIPS,{
                                    "text":GL.NO_ENOUGH_GOLD,
                                    "textFormat":TextFormatLib.format_0x00FF00_14px
                                 });
                              }
                              else
                              {
                                 this._confirmSwitchPOP(function():void
                                 {
                                    _serviceProxy.kill(gold,3);
                                 },this.comp,NAME,StringUtil.substitute(GL.CONFIRM_KILL_ALL,gold),CloseNoticeFuncNode.NODE_ATTACK_ON_GENERALS_KILL_ALL);
                              }
                           }
                           else
                           {
                              sendNotification(NoticeConst.POP_TEXT_TIPS,{
                                 "text":GL.TIMES_NO,
                                 "textFormat":TextFormatLib.format_0x00FF00_14px
                              });
                           }
                           break;
                        case FightLayerComp.BTN_KILL_ONE:
                           MouseManager.ins.setState(MouseManager.state_explosion);
                           break;
                        case SceneBTNComp.BTN_EDIT_HERO:
                           openModule(ModuleName.MODULE_ATTACKTEAMFORMATIONWINDOW,true,2,true,true);
                           break;
                        case SceneBTNComp.BTN_HELP:
                           openModule(ModuleName.MODULE_ATTACKONGENERALSHELPWIN,true,null,true,true);
                           break;
                        case SceneBTNComp.BTN_QUIT:
                           this._quitPOP = PopUpCenter.confirmWin(StringUtil.substitute(Globalization.getString("AttackOnGenerals.28"),this._dataProxy.fightVO.totalScore),function():void
                           {
                              if(comp.stage)
                              {
                                 sendNotification(NoticeConst.POP_TEXT_TIPS,{
                                    "text":StringUtil.substitute(GL.GET_SCORE,_dataProxy.fightVO.totalScore),
                                    "textFormat":TextFormatLib.RED_22
                                 });
                              }
                              _quit();
                           },null,0,true);
                           break;
                        case FailComp.BTN_FIGHT_AGAIN:
                           gold = this._dataProxy.buyFailTimesNeedGold();
                           if(MainData.getInstance().userData.gold_num < gold)
                           {
                              sendNotification(NoticeConst.POP_TEXT_TIPS,{
                                 "text":GL.NO_ENOUGH_GOLD,
                                 "textFormat":TextFormatLib.format_0x00FF00_14px
                              });
                           }
                           else if(gold)
                           {
                              this._confirmSwitchPOP(function():void
                              {
                                 _serviceProxy.fightAgain(gold);
                              },this.comp,FailComp.NAME,StringUtil.substitute(Globalization.getString("AttackOnGenerals.17"),gold),CloseNoticeFuncNode.NODE_ATTACK_ON_GENERALS_FAIL);
                           }
                           else
                           {
                              this._serviceProxy.fightAgain();
                           }
                           break;
                        case FailComp.BTN_FIGHT_OVER:
                           if(this.comp.stage)
                           {
                              sendNotification(NoticeConst.POP_TEXT_TIPS,{
                                 "text":StringUtil.substitute(GL.GET_SCORE,this._dataProxy.fightVO.totalScore),
                                 "textFormat":TextFormatLib.RED_22
                              });
                           }
                           this._quit();
                           break;
                        default:
                           if(sp is SquadCardComp)
                           {
                              this._selecteSquad(sp as SquadCardComp);
                           }
                           else if(Boolean(sp.parent) && Boolean(sp.parent.name.indexOf(FightLayerComp.ROADS) != -1) && this.comp.fightLayer.roadsAndPortals.visible)
                           {
                              this._selecteRoad(sp);
                           }
                     }
                  }
               }
               break;
            case MouseEvent.MOUSE_DOWN:
               w = Core.baseStgW - Core.stgW;
               h = Core.baseStgH - Core.stgH;
               if(w != 0 && h != 0)
               {
                  this.comp.fightLayer.dragLayer.startDrag(false,new Rectangle(-w,-h,w,h));
               }
               break;
            case MouseEvent.MOUSE_UP:
               this.comp.fightLayer.dragLayer.stopDrag();
               break;
            case MouseEvent.MOUSE_OVER:
               if(event.target is Sprite)
               {
                  sp = event.target as Sprite;
                  if(Boolean(sp.parent) && sp.parent.name.indexOf(FightLayerComp.ROADS) != -1)
                  {
                     sp.alpha = 0.2;
                  }
                  else if(Boolean(sp.parent) && sp.parent == this.comp.fightLayer.roleLayer)
                  {
                     roleVO = this._dataProxy.fightVO.roleAll[sp.name];
                     if(roleVO)
                     {
                        if(roleVO.type)
                        {
                           this.comp.fightLayer.updateTip(roleVO.tipName,roleVO.tipLevel,roleVO.tipNPCInfo,roleVO.tipNPCNum1,roleVO.tipNPCNum2,null,null,sp.x - 80,sp.y);
                        }
                        else
                        {
                           this.comp.fightLayer.updateTip(roleVO.tipName,roleVO.tipLevel,null,null,null,roleVO.tipUserSquadName,roleVO.tipUserSquadHerosName,sp.x - 80,sp.y);
                        }
                     }
                  }
               }
               break;
            case MouseEvent.MOUSE_OUT:
               if(event.target is Sprite)
               {
                  sp = event.target as Sprite;
                  if(Boolean(sp.parent) && sp.parent.name.indexOf(FightLayerComp.ROADS) != -1)
                  {
                     sp.alpha = 1;
                  }
               }
         }
         if(Boolean(this.comp) && event.type != MouseEvent.MOUSE_OVER)
         {
            this.comp.fightLayer.updateTip();
         }
      }
      
      private function _closeRoadsAndPortals() : void
      {
         this.comp.fightLayer.roleLayer.mouseChildren = true;
         this.comp.fightLayer.roleLayer.mouseEnabled = true;
         this.comp.fightLayer.roadsAndPortals.visible = false;
         MouseManager.ins.setState(MouseManager.state_none);
         if(this._dataProxy.fightVO.selectedSquad != -1)
         {
            (this.comp.fightLayer.squadList.getChildAt(this._dataProxy.fightVO.selectedSquad) as SquadCardComp).selected.visible = false;
            this._dataProxy.fightVO.selectedSquad = -1;
         }
      }
      
      private function _timerHandler(param1:TimerEvent) : void
      {
         this._timeRun();
      }
      
      private function _timeRun() : void
      {
         var _loc2_:int = 0;
         var _loc3_:int = 0;
         var _loc4_:MovieClip = null;
         var _loc1_:Number = Number(TimeManager.getInstance().getTime());
         if(_loc1_ < this._dataProxy.fightVO.startTime)
         {
            _loc2_ = int((this._dataProxy.fightVO.startTime - _loc1_) / 1000);
            this.comp.updateCD(String(_loc2_));
         }
         if(_loc1_ > this._dataProxy.fightVO.startTime && _loc1_ < this._dataProxy.fightVO.endTime)
         {
            if(!this._dataProxy.fightVO.textFightStart)
            {
               this._dataProxy.fightVO.textFightStart = true;
               this.comp.fightLayer.mouseChildren = true;
               this.comp.fightLayer.mouseEnabled = true;
               this._dataProxy.fightVO.fightState = true;
               this.comp.updateCD();
               if(this._dataProxy.fightVO.firstFight)
               {
                  this.comp.playOnce(Texture.FIGHT_START,-60);
               }
               this._dataProxy.sayTime();
               if(this._dataProxy.fightVO.currentLevel.passTime)
               {
                  this._dataProxy.fightVO.passCD = this._dataProxy.fightVO.currentLevel.passTime;
               }
            }
            this.comp.infoLayer.updateCD(String(int((this._dataProxy.fightVO.endTime - _loc1_) / 1000)) + GL.SECOND);
         }
         if(this._dataProxy.fightVO.passCD > -1)
         {
            this.comp.infoLayer.updatePassInfo(this._dataProxy.passInfo());
         }
         if(!this._dataProxy.fightVO.textNPC && _loc1_ > this._dataProxy.fightVO.eliteCountdown && _loc1_ < this._dataProxy.fightVO.eliteTime)
         {
            this.comp.playOnce(Texture.TEXT_NPC,-60);
            this._dataProxy.fightVO.textNPC = true;
         }
         if(this._dataProxy.fightVO.sayStartTime)
         {
            if(this._dataProxy.fightVO.sayRole == null && _loc1_ > this._dataProxy.fightVO.sayStartTime && Boolean(this.comp.fightLayer.roleLayer.numChildren))
            {
               _loc3_ = Math.floor(Math.random() * this.comp.fightLayer.roleLayer.numChildren);
               _loc4_ = this.comp.fightLayer.roleLayer.getChildAt(_loc3_) as MovieClip;
               this._dataProxy.fightVO.sayRole = this._dataProxy.fightVO.roleAll[_loc4_.name];
               if(this._dataProxy.fightVO.sayRole.speak.length)
               {
                  _loc3_ = Math.floor(Math.random() * this._dataProxy.fightVO.sayRole.speak.length);
                  this.comp.fightLayer.sayUpdate(this._dataProxy.fightVO.sayRole.speak[_loc3_],_loc4_);
               }
            }
            else if(_loc1_ > this._dataProxy.fightVO.sayEndTime)
            {
               this.comp.fightLayer.sayUpdate();
               this._dataProxy.fightVO.sayRole = null;
               this._dataProxy.sayTime();
            }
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
      
      private function _enterFrameHandler(param1:Event) : void
      {
         this.comp.fightLayer.roleWalk(this._dataProxy.fightVO.roleAll,this._dataProxy.fightVO.transferWalk);
      }
      
      private function _swfGetFocus(param1:Event) : void
      {
         this._dataProxy.fightVO.correct = true;
      }
      
      private function _swfLosesFocus(param1:Event) : void
      {
         this._dataProxy.fightVO.correct = false;
      }
      
      private function _killEventListener() : void
      {
         this.comp.removeEventListener(MouseEvent.CLICK,this._compMouseEvent);
         this.comp.removeEventListener(MouseEvent.MOUSE_OVER,this._compMouseEvent);
         this.comp.removeEventListener(MouseEvent.MOUSE_OUT,this._compMouseEvent);
         this.comp.removeEventListener(MouseEvent.MOUSE_DOWN,this._compMouseEvent);
         this.comp.removeEventListener(MouseEvent.MOUSE_UP,this._compMouseEvent);
         this.comp.fightLayer.roleLayer.removeEventListener(Event.ENTER_FRAME,this._enterFrameHandler);
         Core.stg.removeEventListener(Event.ACTIVATE,this._swfGetFocus);
         Core.stg.removeEventListener(Event.DEACTIVATE,this._swfLosesFocus);
      }
      
      private function _show(param1:Object) : void
      {
         this._dataProxy.xmlConfig();
         this._dataProxy.initData(param1);
         this.comp.fightLayer.initSquadList(this._dataProxy.fightVO.squadNum,Boolean(this._dataProxy.fightVO.killAllNPCFree && this._dataProxy.fightVO.killAllNPCTimes),Boolean(this._dataProxy.fightVO.killNPCFree && this._dataProxy.fightVO.killNPCTimes));
         this.comp.fightLayer.updateSquadList(this._dataProxy.fightVO.squadIcon,true);
         this._serviceProxy.entered();
         this.comp.infoLayer.warGrade.setInfo(this._dataProxy.fightVO.members);
         this.comp.infoLayer.warRepaly.setRepaly(this._dataProxy.fightVO.reports);
         if(this.comp.stage)
         {
            sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":Globalization.getString("AttackOnGenerals.45"),
               "textFormat":TextFormatLib.RED_22
            });
         }
      }
      
      private function _quit() : void
      {
         try
         {
            this._killPOP();
            this._killFail();
         }
         catch(e:Error)
         {
         }
         GameScene.closeScene(GameScene.ATTACK_ON_GENERALS_FIGHT_MODULE);
      }
      
      private function _killPOP() : void
      {
         AppFacade.instance.sendNotification(NoticeConst.HANDLE_MODULE,new ModuleParams(ModuleName.MODULE_ATTACKTEAMFORMATIONWINDOW,ModuleParams.act_Close));
         AppFacade.instance.sendNotification(NoticeConst.HANDLE_MODULE,new ModuleParams(ModuleName.MODULE_ATTACKONGENERALSHELPWIN,ModuleParams.act_Close));
         AppFacade.instance.sendNotification(NoticeConst.HANDLE_MODULE,new ModuleParams(ModuleName.MODULE_ATTACKGETPRIZEWIN,ModuleParams.act_Close));
         if(this._goldPOP)
         {
            if(this._goldPOP.isShow)
            {
               this._goldPOP.close();
            }
            this._goldPOP = null;
         }
         if(this._quitPOP)
         {
            if(this._quitPOP.isShow)
            {
               this._quitPOP.close();
            }
            this._quitPOP = null;
         }
      }
      
      private function _killFail() : void
      {
         if(this.comp.fail)
         {
            this.comp.fail.close();
            this.comp.fail.removeEventListener(MouseEvent.CLICK,this._compMouseEvent);
            this.comp.fail = null;
         }
      }
      
      private function _confirmSwitchPOP(param1:Function, param2:Sprite, param3:String, param4:String, param5:int = 0, param6:Function = null) : void
      {
         var dt:Array = null;
         var callback:Function = param1;
         var par:Sprite = param2;
         var unique:String = param3;
         var content:String = param4;
         var node:int = param5;
         var noCallback:Function = param6;
         if(Boolean(node) && Boolean(MainData.getInstance().closeGoldNoticeData.isCloseGoldNotice(node)) || Boolean(GroupWarData.getNotConfirm(unique)))
         {
            callback();
         }
         else
         {
            this._goldPOP = PopUpCenter.getWinByName(par.name + PopUpCenter.CONFIRM_SWITCH_SHOW_WINDOW + unique) as ConfirmSwitchShowWindow;
            if(Boolean(node) && Boolean(this._goldPOP))
            {
               this._goldPOP.cbAlertAgain.isCheck = MainData.getInstance().closeGoldNoticeData.isCloseGoldNotice(node);
            }
            this._goldPOP = PopUpCenter.confirmSwitchShowWin(par,unique,content + TextStyle.CHAR_RETURN_WRAP,callback,noCallback,0,true);
            if(node)
            {
               (this._goldPOP.cbAlertAgain as SwitchButton).addEventListener(ButtonEvent.Button_Update,function():void
               {
                  dt = MainData.getInstance().closeGoldNoticeData.setCloseGoldNotic(node,(_goldPOP.cbAlertAgain as SwitchButton).isCheck);
                  sendNotification(NoticeConst.CS_SET_COSTNOTICE,dt);
               });
            }
            else
            {
               (this._goldPOP.cbAlertAgain as SwitchButton).addEventListener(ButtonEvent.Button_Update,function():void
               {
                  if(!_goldPOP.isAlertAgain)
                  {
                     GroupWarData.notConfirm[GroupWarData.notConfirm.length] = unique;
                  }
               });
               if(!this._goldPOP.isAlertAgain)
               {
                  callback();
               }
            }
         }
      }
      
      public function get comp() : AttackOnGeneralsFightComp
      {
         return viewComponent as AttackOnGeneralsFightComp;
      }
   }
}

