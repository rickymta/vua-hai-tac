package treasure.mediator
{
   import flash.events.KeyboardEvent;
   import game.core.scene.GameScene;
   import game.data.MainData;
   import game.data.PirateMediator;
   import game.data.closeNoticeData.CloseNoticeFuncNode;
   import game.manager.XmlManager;
   import game.mvc.NoticeConst;
   import game.mvc.module.ModuleName;
   import game.mvc.module.ModuleParams;
   import game.xmlParsers.treasure.TreasureConfigManager;
   import mmo.Core;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.control.PopUpCenter;
   import mx.utils.StringUtil;
   import org.puremvc.as3.interfaces.INotification;
   import treasure.command.CmdClearRobCdtime;
   import treasure.command.CmdEnterReturnScene;
   import treasure.command.CmdGetNpcInfo;
   import treasure.command.CmdGetTreasureInfo;
   import treasure.command.CmdHuntReturnByGold;
   import treasure.command.CmdLeaveReturnScene;
   import treasure.command.CmdReGetTreasureInfo;
   import treasure.command.CmdRob;
   import treasure.command.CmdRobNpc;
   import treasure.command.TreasureShipCommand;
   import treasure.events.RobEvent;
   import treasure.events.RobNpcEvent;
   import treasure.events.TreasureEvent;
   import treasure.proxy.TreasureProxy;
   import treasure.proxy.TreasureReturnModel;
   import treasure.ui.TreasureRetureScene;
   import util.Globalization;
   import util.time.TimeManager;
   
   public class TreasureMediator extends PirateMediator
   {
      
      public static const NAME:String = "TreasureMediator";
      
      private var _vc:TreasureRetureScene = null;
      
      public var isSuccessBlack:Boolean;
      
      public function TreasureMediator(param1:TreasureRetureScene)
      {
         super(NAME,param1);
         this._vc = param1;
         this._vc.addEventListener(RobEvent.ROB,this.onRob);
         this._vc.addEventListener(RobNpcEvent.ROBNPC,this.onRobNpc);
         this._vc.addEventListener(TreasureEvent.OPEN_CHOOSE_TREASURE_MAP,this.onOpenChooseTreasureMap);
         this._vc.addEventListener(TreasureEvent.OPEN_EXCHANGE_HAT_CLOAD,this.onOpenExchangeModule);
         this._vc.addEventListener(TreasureEvent.IMMEDIATELY_ARRIVED,this.onImmediatelyArrived);
         this._vc.addEventListener(TreasureEvent.LEAVE,this.onLeave);
         this._vc.addEventListener(TreasureEvent.IMMEDIATELY_ROB,this.onImmediatelyRob);
         this._vc.addEventListener(TreasureEvent.OPEN_TREASURE_SHIP,this.onTreasureShip);
         this._vc.showHandle = this.showHandle;
      }
      
      private function onTreasureShip(param1:TreasureEvent) : void
      {
         sendNotification(NoticeConst.HANDLE_MODULE,new ModuleParams(ModuleName.module_TreasureShip,ModuleParams.act_Open,null,true,true));
         sendNotification(NoticeConst.CS_TREASURE_SHIP_INFO);
      }
      
      private function onOpenExchangeModule(param1:TreasureEvent) : void
      {
         sendNotification(NoticeConst.HANDLE_MODULE,new ModuleParams(ModuleName.module_TreasureExchange,ModuleParams.act_Open,null,true,true));
      }
      
      private function onImmediatelyRob(param1:TreasureEvent) : void
      {
         var event:TreasureEvent = param1;
         if(MainData.getInstance().userData.gold_num < this._vc.currentImmediatelyRobCostGold)
         {
            sendNotification(NoticeConst.POP_TEXT_TIPS,{"text":Globalization.jinbibuzu_qingchudajie});
         }
         else
         {
            PopUpCenter.confirmWin(StringUtil.substitute(Globalization.getString("treasure.19"),this._vc.currentImmediatelyRobCostGold),function():void
            {
               sendNotification(NoticeConst.CS_TREASURE_CLEAR_ROBCDTIME);
            },null,0,true);
         }
      }
      
      private function onLeave(param1:TreasureEvent) : void
      {
         sendNotification(NoticeConst.CS_TREASURE_LEAVE_RETURN_SCENE);
      }
      
      private function onImmediatelyArrived(param1:TreasureEvent) : void
      {
         var event:TreasureEvent = param1;
         if(MainData.getInstance().userData.gold_num < this._vc.currentImmediatelyArrivedCostGold)
         {
            sendNotification(NoticeConst.POP_TEXT_TIPS,{"text":Globalization.jinbibuzu_lijifanhang});
         }
         else if(!MainData.getInstance().closeGoldNoticeData.isCloseGoldNotice(CloseNoticeFuncNode.Node_Treasure_ReturnCD))
         {
            PopUpCenter.confirmWin(StringUtil.substitute(Globalization.getString("treasure.20"),this._vc.currentImmediatelyArrivedCostGold),function():void
            {
               sendNotification(NoticeConst.CS_TREASURE_HUNTRETURNBYGOLD);
            },null,0,true);
         }
         else
         {
            sendNotification(NoticeConst.CS_TREASURE_HUNTRETURNBYGOLD);
         }
      }
      
      private function onOpenChooseTreasureMap(param1:TreasureEvent) : void
      {
         sendNotification(NoticeConst.CS_TREASURE_RE_GETINFO);
      }
      
      private function onRobNpc(param1:RobNpcEvent) : void
      {
         var p:TreasureProxy = null;
         var xml:XML = null;
         var event:RobNpcEvent = param1;
         p = facade.retrieveProxy(TreasureProxy.NAME) as TreasureProxy;
         xml = XmlManager.getXml("npcboat").elements().(@id == event.boat.data.npc_boat_id)[0] as XML;
         if(MainData.getInstance().userData.blood_package < 1)
         {
            sendNotification(NoticeConst.POP_TEXT_TIPS,{"text":Globalization.getString("npcboat.8")});
            return;
         }
         if(event.boat.data.npc_boat_id == 7)
         {
            if(p.myTreasureModel.black_rob_cnt <= 0)
            {
               this._vc.blackGold = 0;
               sendNotification(NoticeConst.POP_TEXT_TIPS,{
                  "text":Globalization.getString("treasureBlackNPC.4"),
                  "textFormat":TextFormatLib.format_verdana_0xff0000_12px
               });
               return;
            }
         }
         else
         {
            if(p.myTreasureModel.robNpcTims < 1)
            {
               sendNotification(NoticeConst.POP_TEXT_TIPS,{"text":Globalization.getString("npcboat.6")});
               return;
            }
            this._vc.blackGold = 0;
         }
         if(event.boat.data.avi_robbed_cnt < 1)
         {
            sendNotification(NoticeConst.POP_TEXT_TIPS,{"text":Globalization.getString("npcboat.7")});
            return;
         }
         PopUpCenter.confirmWin(StringUtil.substitute(StringUtil.substitute(Globalization.shifoudajie,xml.@npc_name)),function():void
         {
            var _loc1_:Boolean = false;
            if(event.boat.isBlack != 0)
            {
               _loc1_ = true;
            }
            else
            {
               _loc1_ = false;
            }
            sendNotification(NoticeConst.CS_TREASURE_NPCROB,{
               "boatId":event.boat.data.npc_boat_id,
               "black":_loc1_
            });
         },null,0,true);
      }
      
      private function onRob(param1:RobEvent) : void
      {
         var p:TreasureProxy;
         var trm:TreasureReturnModel;
         var event:RobEvent = param1;
         this._vc.blackGold = 0;
         if(event.uid == MainData.getInstance().userData.uid)
         {
            return;
         }
         p = facade.retrieveProxy(TreasureProxy.NAME) as TreasureProxy;
         trm = p.treasureRetureModelMap[event.uid] as TreasureReturnModel;
         if(p.myTreasureModel.robNumber >= TreasureConfigManager.robTimes)
         {
            sendNotification(NoticeConst.POP_TEXT_TIPS,{"text":Globalization.nijintianyijing});
            return;
         }
         if(trm.robbedTimes >= TreasureConfigManager.robbedTimes)
         {
            sendNotification(NoticeConst.POP_TEXT_TIPS,{"text":Globalization.gaiwanjiabeiqiangguangle});
            return;
         }
         if(this._vc.isRobCDing)
         {
            PopUpCenter.confirmWin(StringUtil.substitute(Globalization.getString("treasure.4"),this._vc.currentImmediatelyRobCostGold),function():void
            {
               if(MainData.getInstance().userData.gold_num < _vc.currentImmediatelyRobCostGold)
               {
                  sendNotification(NoticeConst.POP_TEXT_TIPS,{"text":Globalization.jinbibuzu_qingchudajie});
                  return;
               }
               sendNotification(NoticeConst.CS_TREASURE_CLEAR_ROBCDTIME,{
                  "autoRob":true,
                  "uid":event.uid
               });
            },null,0,true);
            return;
         }
         PopUpCenter.confirmWin(StringUtil.substitute(Globalization.shifoudajie,trm.name),function():void
         {
            sendNotification(NoticeConst.CS_TREASURE_ROB,event.uid);
         },null,0,true);
      }
      
      private function showHandle(param1:Object) : void
      {
         this.checkDataAvialable(this.onCheckOK);
      }
      
      private function onCheckOK() : void
      {
         var _loc1_:TreasureProxy = facade.retrieveProxy(TreasureProxy.NAME) as TreasureProxy;
         _loc1_.regCallBacks();
         this.sendNotification(NoticeConst.CS_TREASURE_ENTER_RETURN_SCENE);
         this.sendNotification(NoticeConst.CS_TREASURE_GET_NPC_INFO);
      }
      
      override protected function dataSource() : Array
      {
         return [MainData.getInstance().userData,MainData.getInstance().ownFormationsData,MainData.getInstance().groupData];
      }
      
      override public function onRegister() : void
      {
         facade.registerProxy(new TreasureProxy());
         facade.registerCommand(NoticeConst.CS_TREASURE_ENTER_RETURN_SCENE,CmdEnterReturnScene);
         facade.registerCommand(NoticeConst.CS_TREASURE_LEAVE_RETURN_SCENE,CmdLeaveReturnScene);
         facade.registerCommand(NoticeConst.CS_TREASURE_GETINFO,CmdGetTreasureInfo);
         facade.registerCommand(NoticeConst.CS_TREASURE_ROB,CmdRob);
         facade.registerCommand(NoticeConst.CS_TREASURE_NPCROB,CmdRobNpc);
         facade.registerCommand(NoticeConst.CS_TREASURE_CLEAR_ROBCDTIME,CmdClearRobCdtime);
         facade.registerCommand(NoticeConst.CS_TREASURE_HUNTRETURNBYGOLD,CmdHuntReturnByGold);
         facade.registerCommand(NoticeConst.CS_TREASURE_RE_GETINFO,CmdReGetTreasureInfo);
         facade.registerCommand(NoticeConst.CS_TREASURE_GET_NPC_INFO,CmdGetNpcInfo);
         facade.registerCommand(NoticeConst.CS_TREASURE_SHIP_INFO,TreasureShipCommand);
         facade.registerCommand(NoticeConst.BUY_BLACKBOAT,TreasureShipCommand);
      }
      
      override public function listNotificationInterests() : Array
      {
         return [NoticeConst.SC_TREASURE_ENTER_RETURN_SCENE,NoticeConst.SC_TREASURE_GETINFO,NoticeConst.SC_TREASURE_ROB,NoticeConst.SC_TREASURE_CLEAR_ROBCDTIME,NoticeConst.SC_TREASURE_HUNTRETURNBYGOLD,NoticeConst.SC_TREASURE_HUNT_START,NoticeConst.SC_TREASURE_SHIP_START,NoticeConst.SC_TREASURE_RE_GETINFO,NoticeConst.ROB_HAPPEN,NoticeConst.ROBNPC_HAPPEN,NoticeConst.TREASURE_MY_RETURN_OVER,NoticeConst.TREASURE_SCENE_NEW_RETURN,NoticeConst.NPC_TREASUYRE_DATA,NoticeConst.TREASURE_SCENE_RETURN_OVER,NoticeConst.SC_LEAVE_RETURN_SCENE,NoticeConst.STAGE_RESIZE,NoticeConst.SC_TREASURE_GET_NPC_INFO,NoticeConst.BATTLE_PLAY_END,NoticeConst.IS_BLACKBOAT_WIN,NoticeConst.RE_BUY_BLACKBOAT,NoticeConst.HIDE_BLACK_TIP];
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         var data:Object = null;
         var moduleParams:ModuleParams = null;
         var ob:Object = null;
         var currentServerTime:Number = NaN;
         var robOverTime:Number = NaN;
         var str:String = null;
         var notification:INotification = param1;
         var p:TreasureProxy = facade.retrieveProxy(TreasureProxy.NAME) as TreasureProxy;
         data = notification.getBody();
         switch(notification.getName())
         {
            case NoticeConst.SC_LEAVE_RETURN_SCENE:
               facade.sendNotification(NoticeConst.HANDLE_MODULE,new ModuleParams(ModuleName.module_treasureMapChoose,ModuleParams.act_Close));
               p.clearAllCallback();
               p.clearModelObjects();
               GameScene.closeScene(GameScene.TREASURE);
               break;
            case NoticeConst.SC_TREASURE_ENTER_RETURN_SCENE:
               this._vc.addReturnBoats(p.treasureRetureModelMap);
               this.sendNotification(NoticeConst.CS_TREASURE_GETINFO);
               break;
            case NoticeConst.SC_TREASURE_GETINFO:
               this._vc.setMyTreasureContent(p.myTreasureModel);
               this._vc.startRealTimerBoatMoving();
               break;
            case NoticeConst.SC_TREASURE_RE_GETINFO:
               moduleParams = new ModuleParams(ModuleName.module_treasureMapChoose,ModuleParams.act_Open);
               moduleParams.isCenter = true;
               moduleParams.isModel = false;
               sendNotification(NoticeConst.HANDLE_MODULE,moduleParams);
               break;
            case NoticeConst.SC_TREASURE_ROB:
               switch(data.ret)
               {
                  case "ok":
                     currentServerTime = Number(TimeManager.getInstance().getTime());
                     robOverTime = Number(data.robOverTime);
                     this._vc.startRobCountDown(robOverTime - currentServerTime);
                     p.myTreasureModel.robCdTime = robOverTime;
                     if(data.win == 1)
                     {
                        ++p.myTreasureModel.robNumber;
                        this._vc.setMyTreasureContent(p.myTreasureModel);
                     }
                     break;
                  case "lock":
                  case "max":
                  case "nothing":
               }
               break;
            case NoticeConst.SC_TREASURE_CLEAR_ROBCDTIME:
               this._vc.clearRobCD();
               if(data.autoRob)
               {
                  this.sendNotification(NoticeConst.CS_TREASURE_ROB,data.uid);
               }
               break;
            case NoticeConst.SC_TREASURE_HUNTRETURNBYGOLD:
               if(data == "returned")
               {
                  sendNotification(NoticeConst.POP_TEXT_TIPS,{"text":Globalization.getString("treasure.15")});
               }
               else
               {
                  this._vc.clearReturnCDAndHideBtnImmediately();
                  this._vc.setHuntUIsByResidueHuntTimes(p.myTreasureModel.residueHuntTimes);
                  p.myTreasureModel.isReturn = true;
               }
               break;
            case NoticeConst.ROB_HAPPEN:
               this._vc.setRobMsg(data.reportRobStr.toString());
               break;
            case NoticeConst.TREASURE_MY_RETURN_OVER:
               this._vc.clearReturnCDAndHideBtnImmediately();
               this._vc.setHuntUIsByResidueHuntTimes(p.myTreasureModel.residueHuntTimes);
               this._vc.removeReturnBoat(MainData.getInstance().userData.uid);
               break;
            case NoticeConst.TREASURE_SCENE_NEW_RETURN:
               this._vc.addReturnBoat(TreasureReturnModel(data));
               break;
            case NoticeConst.TREASURE_SCENE_RETURN_OVER:
               this._vc.removeReturnBoat(int(data));
               MainData.getInstance().exitTipsData.treasureCount = p.myTreasureModel.residueHuntTimes;
               break;
            case NoticeConst.SC_TREASURE_HUNT_START:
               moduleParams = new ModuleParams(ModuleName.module_treasureMapChoose,ModuleParams.act_Close);
               sendNotification(NoticeConst.HANDLE_MODULE,moduleParams);
               p.myTreasureModel.endTime += TreasureConfigManager.returnCdTime;
               --p.myTreasureModel.residueHuntTimes;
               MainData.getInstance().exitTipsData.treasureCount = p.myTreasureModel.residueHuntTimes;
               p.myTreasureModel.isReturn = false;
               this._vc.setHuntContent(p.myTreasureModel.residueHuntTimes);
               this._vc.startReturn(TreasureConfigManager.returnCdTime);
               this._vc.playHuntCartoon();
               break;
            case NoticeConst.SC_TREASURE_SHIP_START:
               --p.myTreasureModel.residueHuntTimes;
               --MainData.getInstance().exitTipsData.treasureCount;
               p.myTreasureModel.isReturn = false;
               this._vc.setHuntContent(p.myTreasureModel.residueHuntTimes);
               this._vc.startReturn(TreasureConfigManager.returnCdTime);
               this._vc.playHuntCartoon();
               break;
            case NoticeConst.STAGE_RESIZE:
               this._vc.ui.setAlignRightUIPos();
               break;
            case NoticeConst.SC_TREASURE_GET_NPC_INFO:
               this._vc.playMc(data);
               this._vc.addNpcBoats(data);
               break;
            case NoticeConst.NPC_TREASUYRE_DATA:
               this._vc.updateNpcBoats(data);
               break;
            case NoticeConst.ROBNPC_HAPPEN:
               this._vc.setRobMsg(data.toString());
               break;
            case NoticeConst.BATTLE_PLAY_END:
               if(this._vc.blackGold != 0 && !this.isSuccessBlack)
               {
                  str = Globalization.getString("treasureBlackNPC.5");
                  PopUpCenter.confirmWin(StringUtil.substitute(str,this._vc.blackGold),function():void
                  {
                     if(MainData.getInstance().userData.gold_num < _vc.blackGold)
                     {
                        sendNotification(NoticeConst.POP_TEXT_TIPS,{
                           "text":Globalization.getString("Globalization.385"),
                           "textFormat":TextFormatLib.format_verdana_0xff0000_12px
                        });
                        return;
                     }
                     sendNotification(NoticeConst.BUY_BLACKBOAT,_vc.blackGold);
                  },function():void
                  {
                     _vc.blackGold = 0;
                  },0,true);
               }
               Core.stg.addEventListener(KeyboardEvent.KEY_DOWN,this.downHandler);
               break;
            case NoticeConst.IS_BLACKBOAT_WIN:
               ob = notification.getBody();
               this.isSuccessBlack = ob.issuccess;
               break;
            case NoticeConst.RE_BUY_BLACKBOAT:
               this._vc.blackGold = 0;
               break;
            case NoticeConst.HIDE_BLACK_TIP:
               if(this._vc.ui.blackCartoon)
               {
                  this._vc.ui.blackCartoon.stop();
                  this._vc.ui.blackCartoon.visible = false;
               }
               break;
            default:
               throw new Error("错误的消息名称!");
         }
      }
      
      private function downHandler(param1:KeyboardEvent) : void
      {
         if(param1.keyCode == 27)
         {
            this._vc.blackGold = 0;
         }
         Core.stg.removeEventListener(KeyboardEvent.KEY_DOWN,this.downHandler);
      }
   }
}

