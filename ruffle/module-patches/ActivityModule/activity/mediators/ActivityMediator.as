package activity.mediators
{
   import activity.command.ActivityCommonCommand;
   import activity.command.ActivityStrideBallteCommand;
   import activity.manager.ActivityConfigs;
   import activity.manager.ActivityXmlManager;
   import activity.proxy.ActivityCommonProxy;
   import activity.proxy.ActivityStrideBattleProxy;
   import activity.view.ActivityWindow;
   import flash.geom.Point;
   import game.core.scene.GameScene;
   import game.data.MainData;
   import game.data.PirateMediator;
   import game.items.ItemManager;
   import game.items.ItemQualityInfo;
   import game.items.framework.interfaces.IBasicInterface;
   import game.modules.activity.command.ActivityCommand;
   import game.modules.activity.proxy.ActivityProxy;
   import game.modules.chat.msgInfo.MessageReceive;
   import game.mvc.AppFacade;
   import game.mvc.NoticeConst;
   import game.mvc.module.ModuleParams;
   import game.net.BabelTimeSocket;
   import game.net.NetConst;
   import game.net.SocketCallback;
   import game.net.SocketDataEvent;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.control.PopUpCenter;
   import mx.utils.StringUtil;
   import org.puremvc.as3.interfaces.INotification;
   import util.Globalization;
   
   public class ActivityMediator extends PirateMediator
   {
      
      public static const NAME:String = "activity.mediators.ActivityMediator";
      
      private var _activetyWindow:ActivityWindow;
      
      private var _showData:Object;
      
      private var _needDataArr:Array = [12,13];
      
      public function ActivityMediator(param1:ActivityWindow = null)
      {
         super(NAME);
         this._activetyWindow = param1 as ActivityWindow;
         this._activetyWindow.showHander = this.showHandler;
      }
      
      private function showHandler(param1:Object) : void
      {
         this._showData = param1;
         MainData.getInstance().serviceChallengeData.resetAvailable();
         MainData.getInstance().guildChallengeData.resetAvailable();
         MainData.getInstance().teamChallengeData.resetAvailable();
         MainData.getInstance().peakFightData.resetAvailable();
         checkDataAvialable(this.onComplete);
      }
      
      private function onComplete() : void
      {
         sendNotification(NoticeConst.CS_CANRECIEVE_SHIP,ActivityConfigs.CARD_SHOP);
         if(MainData.getInstance().userData.guild_id != 0)
         {
            sendNotification(NoticeConst.CS_GET_MYGUILD_INFO_ACTIVITY);
         }
         sendNotification(NoticeConst.CS_BOAT_CHALLENGE_ISAPPLY);
         sendNotification(NoticeConst.CS_PIRATE_ARENA_ISAPPLY);
         sendNotification(NoticeConst.CS_STRONG_HAS_SAVED);
      }
      
      override protected function dataSource() : Array
      {
         return [MainData.getInstance().groupData,MainData.getInstance().serviceChallengeData,MainData.getInstance().guildChallengeData,MainData.getInstance().teamChallengeData,MainData.getInstance().guildData];
      }
      
      private function onHonourExchange(param1:int, param2:int, param3:Point) : void
      {
         var userBagGridNum:int;
         var temp:IBasicInterface;
         var itemName:String;
         var color:uint;
         var itemColor:String;
         var itemInfo:Object = null;
         var tempId:int = 0;
         var unitIntegral:int = 0;
         var popText:String = null;
         var exchangeId:int = param1;
         var exchangeNum:int = param2;
         var itemPoint:Point = param3;
         var proxy:ActivityProxy = facade.retrieveProxy(ActivityProxy.NAME) as ActivityProxy;
         itemInfo = ActivityXmlManager.getExchangeInfoByExchangeId(exchangeId,ActivityConfigs.HONOUR_SHOP);
         tempId = int(itemInfo.tempId);
         unitIntegral = int(itemInfo.integral);
         var lv:int = int(itemInfo.lv);
         var prestige:int = int(itemInfo.prestige);
         var userLv:int = int(MainData.getInstance().groupData.roleModle.level);
         var userPrestige:Number = Number(MainData.getInstance().userData.prestige_num);
         var exchangeTimes:int = int(proxy.getItemExchangeTimes(exchangeId));
         if(itemInfo.limitTimes > 0)
         {
            if(exchangeTimes >= itemInfo.limitTimes)
            {
               sendNotification(NoticeConst.POP_TEXT_TIPS,{
                  "text":Globalization.getString("activity.53"),
                  "textFormat":TextFormatLib.format_0xFF0000_14px
               });
               return;
            }
         }
         if(proxy.honourIntegral < unitIntegral * exchangeNum)
         {
            sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":Globalization.getString("activity.32"),
               "textFormat":TextFormatLib.format_0xFF0000_14px
            });
            return;
         }
         if(userLv < lv)
         {
            sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":Globalization.getString("activity.33"),
               "textFormat":TextFormatLib.format_0xFF0000_14px
            });
            return;
         }
         if(userPrestige < prestige)
         {
            sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":Globalization.getString("activity.34"),
               "textFormat":TextFormatLib.format_0xFF0000_14px
            });
            return;
         }
         userBagGridNum = int(MainData.getInstance().bagData.userBag.getLastGridsNum());
         if(userBagGridNum == 0)
         {
            sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":Globalization.getString("equipment.43"),
               "textFormat":TextFormatLib.format_0xFF0000_14px
            });
            return;
         }
         temp = ItemManager.getInstance().getItemTemplate(tempId.toString());
         itemName = temp.name;
         color = uint(ItemQualityInfo.getQualityColor(temp.quality));
         itemColor = MessageReceive.parseColor(color);
         if(itemInfo.limitTimes > 0)
         {
            popText = StringUtil.substitute(Globalization.getString("activity.54"),itemName,itemColor,itemInfo.limitTimes - exchangeTimes,itemInfo.num * exchangeNum);
         }
         else
         {
            popText = StringUtil.substitute(Globalization.getString("activity.55"),itemName,itemColor,itemInfo.num * exchangeNum);
         }
         PopUpCenter.confirmWin(popText,function():void
         {
            sendNotification(NoticeConst.CS_HONOUR_SHOP_EXCHANGE,{
               "exchangeId":exchangeId,
               "tempId":tempId,
               "getNum":itemInfo.num * exchangeNum,
               "itemPoint":itemPoint,
               "integral":unitIntegral * exchangeNum,
               "exchangeType":ActivityConfigs.HONOUR_SHOP,
               "exchangeNum":exchangeNum
            });
         },null,0,true);
      }
      
      override public function onRegister() : void
      {
         if(!facade.hasProxy(ActivityProxy.NAME))
         {
            facade.registerProxy(new ActivityProxy());
         }
         if(!facade.hasProxy(ActivityStrideBattleProxy.NAME))
         {
            facade.registerProxy(new ActivityStrideBattleProxy());
         }
         facade.registerCommand(NoticeConst.GETBOSSBOT,ActivityCommand);
         facade.registerCommand(NoticeConst.SETBOSSBOT,ActivityCommand);
         facade.registerCommand(NoticeConst.UNSETBOSSBOT,ActivityCommand);
         facade.registerCommand(NoticeConst.CS_TOGET_BATTLEFIGHT_INFO,ActivityCommand);
         facade.registerCommand(NoticeConst.CS_SET_BATTLEFIGHT_AUTO,ActivityCommand);
         facade.registerCommand(NoticeConst.CS_ENTER_HONOUR_SHOP,ActivityCommand);
         facade.registerCommand(NoticeConst.CS_HONOUR_SHOP_EXCHANGE,ActivityCommand);
         facade.registerCommand(NoticeConst.CS_SERVICECHALLENGE_APPLY,ActivityStrideBallteCommand);
         facade.registerCommand(NoticeConst.CS_GET_SERVICECHALLENGE_PRIZE,ActivityStrideBallteCommand);
         facade.registerCommand(NoticeConst.CS_ACTIVITY_CARD_LOGIN,ActivityCommand);
         facade.registerCommand(NoticeConst.CS_ACTIVITY_PEAKKING_LOGIN,ActivityCommand);
         facade.registerCommand(NoticeConst.CS_CANRECIEVE_SHIP,ActivityCommonCommand);
         facade.registerCommand(NoticeConst.CS_RECIEVE_CARDSHIP,ActivityCommonCommand);
         facade.registerCommand(NoticeConst.CS_GET_MYGUILD_INFO_ACTIVITY,ActivityCommand);
         facade.registerCommand(NoticeConst.CS_GUILDCHALLENGE_APPLY,ActivityStrideBallteCommand);
         facade.registerCommand(NoticeConst.CS_GUILDCHALLENGE_GETPRIZE,ActivityStrideBallteCommand);
         facade.registerCommand(NoticeConst.SAVE_BOSS_LINEUP,ActivityCommand);
         facade.registerCommand(NoticeConst.CS_TEAM_CHALLENGE_DISMISS,ActivityStrideBallteCommand);
         facade.registerCommand(NoticeConst.CS_BOAT_CHALLENGE_ISAPPLY,ActivityStrideBallteCommand);
         facade.registerCommand(NoticeConst.CS_BOAT_CHALLENGE_APPLY,ActivityStrideBallteCommand);
         facade.registerCommand(NoticeConst.CS_ACTIVITY_BOAT_LOGIN,ActivityCommand);
         facade.registerCommand(NoticeConst.CS_PIRATE_ARENA_ISAPPLY,ActivityStrideBallteCommand);
         facade.registerCommand(NoticeConst.CS_PIRATE_ARENA_APPLY,ActivityStrideBallteCommand);
         facade.registerCommand(NoticeConst.CS_PIRATE_ARENA_UPDATE_INFO,ActivityStrideBallteCommand);
         facade.registerCommand(NoticeConst.CS_TOGET_STRONGWORLD_FIGHT,ActivityStrideBallteCommand);
         facade.registerCommand(NoticeConst.CS_STRONG_SAVEFORMATION,ActivityStrideBallteCommand);
         facade.registerCommand(NoticeConst.CS_STRONG_HAS_SAVED,ActivityStrideBallteCommand);
         facade.registerCommand(NoticeConst.CS_TOGET_STRONG_WORLD_RANK,ActivityStrideBallteCommand);
         facade.registerCommand(NoticeConst.CS_OPEN_BLACK_SHOPVIP,ActivityCommonCommand);
         facade.registerCommand(NoticeConst.CS_SET_BLACKSHOP_MC_SHOW,ActivityCommonCommand);
         facade.registerCommand(NoticeConst.CS_BLACKSHOP_ACITIVYT_OPEN,ActivityCommonCommand);
         facade.registerCommand(NoticeConst.CS_GET_WORLDFIGHT_SIGNUP_ADANCE,ActivityCommonCommand);
         facade.registerCommand(NoticeConst.CS_GET_WORLDFIGHT_SIGNUP_NORMAL,ActivityCommonCommand);
         facade.registerCommand(NoticeConst.CS_WORLDFIGHT_GETSELECT_INFO,ActivityCommonCommand);
         facade.registerCommand(NoticeConst.CS_WORLDFIGHT_UPDATE_SIGNUPINFO,ActivityCommonCommand);
         facade.registerCommand(NoticeConst.CS_SET_GUILD_DEFEND_AUTO,ActivityCommonCommand);
         facade.registerCommand(NoticeConst.CS_GUILD_DEFEND_INIT,ActivityCommonCommand);
      }
      
      override public function onRemove() : void
      {
         facade.removeProxy(ActivityStrideBattleProxy.NAME);
         facade.removeProxy(ActivityCommonProxy.NAME);
         facade.removeCommand(NoticeConst.GETBOSSBOT);
         facade.removeCommand(NoticeConst.SETBOSSBOT);
         facade.removeCommand(NoticeConst.UNSETBOSSBOT);
         facade.removeCommand(NoticeConst.CS_ENTER_HONOUR_SHOP);
         facade.removeCommand(NoticeConst.CS_HONOUR_SHOP_EXCHANGE);
         facade.removeCommand(NoticeConst.CS_SERVICECHALLENGE_APPLY);
         facade.removeCommand(NoticeConst.CS_GET_SERVICECHALLENGE_PRIZE);
         facade.removeCommand(NoticeConst.CS_CANRECIEVE_SHIP);
         facade.removeCommand(NoticeConst.CS_RECIEVE_CARDSHIP);
         facade.removeCommand(NoticeConst.CS_GET_MYGUILD_INFO_ACTIVITY);
         facade.removeCommand(NoticeConst.CS_GUILDCHALLENGE_APPLY);
         facade.removeCommand(NoticeConst.CS_GUILDCHALLENGE_GETPRIZE);
         facade.removeCommand(NoticeConst.SAVE_BOSS_LINEUP);
         facade.removeCommand(NoticeConst.CS_TEAM_CHALLENGE_DISMISS);
         facade.removeCommand(NoticeConst.CS_BOAT_CHALLENGE_ISAPPLY);
         facade.removeCommand(NoticeConst.CS_BOAT_CHALLENGE_APPLY);
         facade.removeCommand(NoticeConst.CS_ACTIVITY_BOAT_LOGIN);
         facade.removeCommand(NoticeConst.CS_PIRATE_ARENA_ISAPPLY);
         facade.removeCommand(NoticeConst.CS_PIRATE_ARENA_APPLY);
         facade.removeCommand(NoticeConst.CS_TOGET_STRONGWORLD_FIGHT);
         facade.removeCommand(NoticeConst.CS_STRONG_SAVEFORMATION);
         facade.removeCommand(NoticeConst.CS_TOGET_STRONG_WORLD_RANK);
         facade.removeCommand(NoticeConst.CS_OPEN_BLACK_SHOPVIP);
         facade.removeCommand(NoticeConst.CS_SET_BLACKSHOP_MC_SHOW);
         facade.removeCommand(NoticeConst.CS_BLACKSHOP_ACITIVYT_OPEN);
         facade.removeCommand(NoticeConst.CS_TOGET_BATTLEFIGHT_INFO);
         facade.removeCommand(NoticeConst.CS_SET_BATTLEFIGHT_AUTO);
         facade.removeCommand(NoticeConst.CS_GET_WORLDFIGHT_SIGNUP_ADANCE);
         facade.removeCommand(NoticeConst.CS_GET_WORLDFIGHT_SIGNUP_NORMAL);
         facade.removeCommand(NoticeConst.CS_WORLDFIGHT_GETSELECT_INFO);
         facade.removeCommand(NoticeConst.CS_WORLDFIGHT_UPDATE_SIGNUPINFO);
         facade.removeCommand(NoticeConst.CS_SET_GUILD_DEFEND_AUTO);
         facade.removeCommand(NoticeConst.CS_GUILD_DEFEND_INIT);
      }
      
      override public function listNotificationInterests() : Array
      {
         return [NoticeConst.SC_BOSS_CANTERCHECK,NoticeConst.SC_SETBOSSBOT,ActivityConfigs.ENTER_PIRATE_BATTLE,NoticeConst.SC_ENTER_HONOUR_SHOP,NoticeConst.SC_HONOUR_SHOP_EXCHANGE,NoticeConst.SC_SERVICECHALLENGE_APPLY,NoticeConst.SC_GET_SERVICECHALLENGE_PRIZE,NoticeConst.SC_CANRECIEVE_SHIP,NoticeConst.SAVE_BOSS_LINEUP_SUC,NoticeConst.SC_GUILDCHALLENGE_APPLY,NoticeConst.SC_GUILDCHALLENGE_GETPRIZE,NoticeConst.SC_GUILDSERVICEWAR_GETGUILDWARINFO,NoticeConst.SC_TEAM_CHALLENGE_DISMISS,ActivityConfigs.HONOUR_SHOP,NoticeConst.SC_BOAT_CHALLENGE_APPLY,NoticeConst.SC_BOAT_CHALLENGE_ISAPPLY,NoticeConst.SC_PIRATE_ARENA_ISAPPLY,NoticeConst.SC_PIRATE_ARENA_APPLY,NoticeConst.TO_ENTER_STRONGWORLD_FIGHT,NoticeConst.SC_BLACKSHOP_ACITIVYT_OPEN,NoticeConst.SC_TOGET_BATTLEFIGHT_INFO,NoticeConst.SC_SET_BATTLEFIGHT_AUTO,NoticeConst.SC_STRONG_HAS_SAVED,NoticeConst.SC_GET_WORLDFIGHT_SIGNUP_ADANCE,NoticeConst.SC_GET_WORLDFIGHT_SIGNUP_NORMAL,NoticeConst.SC_WORLDFIGHT_GETSELECT_INFO,NoticeConst.SC_WORLDFIGHT_UPDATE_SIGNUPINFO
         ,NoticeConst.SC_WORLDFIGHT_GETUSER_PEAKINFO,NoticeConst.UPDATE_WORLDFIGHT_GETUSER_PEAKINFO,NoticeConst.SC_SET_GUILD_DEFEND_AUTO,NoticeConst.SC_GUILD_DEFEND_INIT];
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         var proxy:ActivityProxy = null;
         var exchangeId:int = 0;
         var exchangeTimes:int = 0;
         var notification:INotification = param1;
         var data:Object = notification.getBody();
         proxy = facade.retrieveProxy(ActivityProxy.NAME) as ActivityProxy;
         var exchangeProxy:ActivityCommonProxy = facade.retrieveProxy(ActivityCommonProxy.NAME) as ActivityCommonProxy;
         switch(notification.getName())
         {
            case NoticeConst.SC_BOSS_CANTERCHECK:
               this._activetyWindow.setBtnEnabled(data as Array);
               break;
            case NoticeConst.SC_SETBOSSBOT:
               this._activetyWindow.setBossBot(data);
               break;
            case ActivityConfigs.ENTER_PIRATE_BATTLE:
               BabelTimeSocket.getInstance().sendMessage(NetConst.CS_GROUP_WAR_ENTER,new SocketCallback(NetConst.RE_GROUP_WAR_ENTER));
               BabelTimeSocket.getInstance().regCallback(NetConst.RE_GROUP_WAR_ENTER,this.getBattleInfoBack);
               break;
            case NoticeConst.SC_ENTER_HONOUR_SHOP:
               this._activetyWindow.enterHonourShop(proxy.honourIntegral);
               break;
            case NoticeConst.SC_HONOUR_SHOP_EXCHANGE:
               exchangeId = int(notification.getBody());
               exchangeTimes = int(proxy.getItemExchangeTimes(exchangeId));
               this._activetyWindow.exchangeHonourShop(proxy.honourIntegral,exchangeId,exchangeTimes);
               break;
            case NoticeConst.SC_SERVICECHALLENGE_APPLY:
               this._activetyWindow.kingApplyUpdate();
               break;
            case NoticeConst.SC_GET_SERVICECHALLENGE_PRIZE:
               this._activetyWindow.kingGetPrizeUpdate();
               break;
            case NoticeConst.SC_CANRECIEVE_SHIP:
               this._activetyWindow.setCardPrizeBtn(exchangeProxy.isCanGetCardPrize);
               break;
            case NoticeConst.SC_GUILDCHALLENGE_APPLY:
               this._activetyWindow.guildApplyUpdate();
               break;
            case NoticeConst.SC_GUILDCHALLENGE_GETPRIZE:
               this._activetyWindow.guildGetPrizeUpdate();
               break;
            case NoticeConst.SC_GUILDSERVICEWAR_GETGUILDWARINFO:
               this._activetyWindow.guildMemberUpdate();
               break;
            case NoticeConst.SAVE_BOSS_LINEUP_SUC:
               this._activetyWindow.bossLineSaveSuccess();
               break;
            case NoticeConst.SC_TEAM_CHALLENGE_DISMISS:
               this._activetyWindow.updateTeamBattleBtn();
               break;
            case ActivityConfigs.HONOUR_SHOP:
               this.onHonourExchange(data.exchangeId,data.exchangeNum,data.itemPoint);
               break;
            case NoticeConst.SC_BOAT_CHALLENGE_ISAPPLY:
               ++this._activetyWindow.dataNum;
               if(this._activetyWindow.dataNum >= this._needDataArr.length)
               {
                  this._activetyWindow.showWinHandler(this._showData);
               }
               this._activetyWindow.updateBoatBattleBtn();
               break;
            case NoticeConst.SC_BOAT_CHALLENGE_APPLY:
               this._activetyWindow.updateBoatBattleBtn();
               break;
            case NoticeConst.SC_PIRATE_ARENA_ISAPPLY:
               ++this._activetyWindow.dataNum;
               if(this._activetyWindow.dataNum >= this._needDataArr.length)
               {
                  this._activetyWindow.showWinHandler(this._showData);
               }
               this._activetyWindow.updatePirateArenaBtn();
               break;
            case NoticeConst.SC_PIRATE_ARENA_APPLY:
               this._activetyWindow.updatePirateArenaBtn();
               break;
            case NoticeConst.TO_ENTER_STRONGWORLD_FIGHT:
               sendNotification(NoticeConst.CS_TOGET_STRONGWORLD_FIGHT);
               break;
            case NoticeConst.SC_BLACKSHOP_ACITIVYT_OPEN:
               if(MainData.getInstance().userData.isCloseBlackShopMC != 0)
               {
                  if(MainData.getInstance().blackShopData.highExist == 1 || MainData.getInstance().blackShopData.lowExist == 1)
                  {
                     this._activetyWindow.showWinHandler("blackShop");
                     this._activetyWindow.blackShopBtnUpdata();
                  }
                  else
                  {
                     this._activetyWindow.showWinHandler(this._showData);
                  }
               }
               else
               {
                  this._activetyWindow.showWinHandler(this._showData);
                  sendNotification(NoticeConst.BLACKSHOP_SHOW_EFFECT,false);
               }
               break;
            case NoticeConst.SC_TOGET_BATTLEFIGHT_INFO:
               if(data.boo)
               {
                  this._activetyWindow.openBattleFightSet();
               }
               else
               {
                  this._activetyWindow.setBattleFightObj(data.curdata);
               }
               break;
            case NoticeConst.SC_SET_BATTLEFIGHT_AUTO:
               break;
            case NoticeConst.SC_STRONG_HAS_SAVED:
               this._activetyWindow.isSaveFormationb = Boolean(data.have_upload_formation);
               this._activetyWindow.strongWorldSaveFormation(Boolean(data.have_upload_formation));
               break;
            case NoticeConst.SC_GET_WORLDFIGHT_SIGNUP_ADANCE:
               this._activetyWindow.peakFIghtHandleApplySuccess(notification.getName(),data);
               break;
            case NoticeConst.SC_GET_WORLDFIGHT_SIGNUP_NORMAL:
               this._activetyWindow.peakFIghtHandleApplySuccess(notification.getName(),data);
               break;
            case NoticeConst.SC_WORLDFIGHT_GETSELECT_INFO:
               this._activetyWindow.showWinnerWin(data);
               break;
            case NoticeConst.SC_WORLDFIGHT_UPDATE_SIGNUPINFO:
               this._activetyWindow.peakFightShowUpdateBattleInfo(data);
               break;
            case NoticeConst.SC_WORLDFIGHT_GETUSER_PEAKINFO:
               break;
            case NoticeConst.UPDATE_WORLDFIGHT_GETUSER_PEAKINFO:
               MainData.getInstance().peakFightData.resetAvailable();
               checkDataAvialable(function():void
               {
               });
               this._activetyWindow.clearItemBtns();
               this._activetyWindow.showWinHandler("peakFight");
               break;
            case NoticeConst.SC_SET_GUILD_DEFEND_AUTO:
               if(data == "ok")
               {
                  sendNotification(NoticeConst.CS_GUILD_DEFEND_INIT,{"openWin":false});
               }
               break;
            case NoticeConst.SC_GUILD_DEFEND_INIT:
               this._activetyWindow.setGuildDefendObj(data);
               MainData.getInstance().guildDefendData.data = data.data;
               break;
            default:
               throw new Error("don\'t found [" + notification.getName() + "] function");
         }
      }
      
      private function openModule(param1:String, param2:Object = null, param3:Boolean = true) : void
      {
         var _loc4_:ModuleParams = new ModuleParams(param1);
         if(param3)
         {
            _loc4_.action = ModuleParams.act_Open;
            _loc4_.data = param2;
            sendNotification(NoticeConst.HANDLE_MODULE,_loc4_);
         }
      }
      
      private function getBattleInfoBack(param1:SocketDataEvent) : void
      {
         BabelTimeSocket.getInstance().removeCallback(NetConst.RE_GROUP_WAR_ENTER,this.getBattleInfoBack);
         if(param1.data.ret == "ok")
         {
            GameScene.enterScene(GameScene.PIRATE_BATTLE_FIELD_MODULE,param1.data.res);
         }
         else if(param1.data.ret == "full")
         {
            AppFacade.instance.sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":Globalization.getString("activity.35"),
               "textFormat":TextFormatLib.format_0xFF0000_14px
            });
         }
         else
         {
            AppFacade.instance.sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":Globalization.getString("activity.36"),
               "textFormat":TextFormatLib.format_0xFF0000_14px
            });
         }
      }
   }
}

