package chat.mvc.mediator
{
   import chat.event.SendMessageEvent;
   import chat.mvc.command.AnnounceCommand;
   import chat.mvc.command.ChatCommand;
   import chat.mvc.command.HornCommand;
   import chat.mvc.command.ItemInfoCommand;
   import chat.mvc.proxy.ItemInfoProxy;
   import chat.mvc.proxy.MessageSend;
   import chat.mvc.proxy.MsgSendCollProxy;
   import chat.mvc.proxy.NetConnectProxy;
   import chat.mvc.view.ChatPanel;
   import com.greensock.TweenMax;
   import flash.display.DisplayObject;
   import flash.events.DataEvent;
   import flash.events.Event;
   import flash.events.KeyboardEvent;
   import flash.events.MouseEvent;
   import flash.events.TextEvent;
   import flash.events.TimerEvent;
   import flash.geom.Point;
   import flash.utils.ByteArray;
   import flash.utils.Dictionary;
   import flash.utils.Timer;
   import flash.utils.setTimeout;
   import game.Environment;
   import game.core.scene.GameScene;
   import game.data.MainData;
   import game.data.ModuleData;
   import game.data.PirateMediator;
   import game.data.group.HeroData;
   import game.data.openSwitch.OpenSwitchEnum;
   import game.items.ItemManager;
   import game.items.framework.interfaces.IBasicInterface;
   import game.items.framework.items.Item;
   import game.items.framework.items.ItemFactory;
   import game.items.framework.templates.Template_Equipment;
   import game.items.framework.templates.Template_Treasure;
   import game.manager.GlobalDataManager;
   import game.manager.UIManager;
   import game.manager.XmlManager;
   import game.modules.MenuInfo;
   import game.modules.card.manager.CardManager;
   import game.modules.card.manager.GamesterStates;
   import game.modules.chat.msgInfo.ChannelLib;
   import game.modules.chat.msgInfo.MessageCollection;
   import game.modules.chat.msgInfo.MessageReceive;
   import game.modules.chat.proxy.MsgReceiveCollProxy;
   import game.modules.chat.text.TextLayoutManager;
   import game.modules.elves.manager.ElvesManager;
   import game.modules.task.model.TeamTools;
   import game.modules.user.UserBaseInfoGroup;
   import game.mvc.AppFacade;
   import game.mvc.NoticeConst;
   import game.mvc.module.ModuleManager;
   import game.mvc.module.ModuleName;
   import game.mvc.module.ModuleParams;
   import mmo.Config;
   import mmo.Core;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.control.infoMC.IconInfoMC;
   import mx.utils.StringUtil;
   import org.puremvc.as3.interfaces.INotification;
   import util.Globalization;
   import util.StringToDate;
   import util.openModule;
   import util.time.TimeManager;
   
   public class ChatMediator extends PirateMediator
   {
      
      public static const NAME:String = "chat.mvc.mediator.ChatMediator";
      
      private const SHOWITEM_TIME:int = 15;
      
      private var showItemTimer:Timer;
      
      private var startTime:Number;
      
      private var timerMap:Dictionary;
      
      private var freshContentTime:Timer;
      
      private var isShow:Boolean;
      
      private var startTimeMap:Dictionary;
      
      private var timeSpaceMap:Dictionary;
      
      private var iconMCPoint:Point;
      
      public function ChatMediator(param1:Object = null)
      {
         super(NAME,param1);
         this.isShow = false;
         ChatPanel(param1).showHandler = this.showHandler;
         ChatPanel(param1).closeHandler = this.closeHandler;
         ChatPanel(param1).addEventListener(SendMessageEvent.SENDMSG,this.sendMsgHandler);
         ChatPanel(param1).addEventListener(TextEvent.LINK,this.onLink);
         ChatPanel(param1).addEventListener(ChatPanel.CHANGE_CHANNEL,this.changeChannelHandler);
         ChatPanel(param1).addEventListener(ChatPanel.OPEN_GM,this.openGMHandler);
         ChatPanel(param1).addEventListener(ChatPanel.OPEN_HORN,this.openHornHandler);
         ChatPanel(param1).addEventListener(KeyboardEvent.KEY_UP,this.keyUPHandler);
         ChatPanel(param1).addEventListener(KeyboardEvent.KEY_DOWN,this.keyDownHandler);
         this.showItemTimer = new Timer(1000);
         this.showItemTimer.addEventListener(TimerEvent.TIMER,this.timerChangeHandler);
         this.timerMap = new Dictionary();
         this.timerMap[ChannelLib.CHANNEL_GROUP] = new Timer(1000);
         this.timerMap[ChannelLib.CHANNEL_GUILD] = new Timer(1000);
         this.timerMap[ChannelLib.CHANNEL_PRIVATE] = new Timer(1000);
         this.timerMap[ChannelLib.CHANNEL_WORLD] = new Timer(1000);
         this.timeSpaceMap = new Dictionary();
         this.timeSpaceMap[ChannelLib.CHANNEL_GROUP] = 3000;
         this.timeSpaceMap[ChannelLib.CHANNEL_GUILD] = 1000;
         this.timeSpaceMap[ChannelLib.CHANNEL_PRIVATE] = 1000;
         this.timeSpaceMap[ChannelLib.CHANNEL_WORLD] = 3000;
         this.startTimeMap = new Dictionary();
         this.freshContentTime = new Timer(1000);
         this.freshContentTime.addEventListener(TimerEvent.TIMER,this.freshChatContent);
         this.refreshMsgInfo(ChannelLib.CHANNEL_GENERAL);
      }
      
      private function closeHandler() : void
      {
         this.freshContentTime.stop();
      }
      
      private function showHandler(param1:Object) : void
      {
         checkDataAvialable(this.checkOver);
      }
      
      private function checkOver() : void
      {
         this.freshChatContent(null);
         this.freshContentTime.reset();
         this.freshContentTime.start();
         if(Config.gm)
         {
            this.tweenToBig(ChatPanel(viewComponent)._chatMc.btn_gm);
         }
         if(!this.isShow)
         {
            sendNotification(NoticeConst.CS_ANNOUNCE_GETINFOS);
            this.isShow = true;
         }
      }
      
      private function freshChatContent(param1:TimerEvent) : void
      {
         var _loc2_:String = ChatPanel(viewComponent).currentChannel;
         this.refreshMsgInfo(_loc2_,true);
      }
      
      private function keyDownHandler(param1:KeyboardEvent) : void
      {
         param1.stopImmediatePropagation();
      }
      
      private function keyUPHandler(param1:KeyboardEvent) : void
      {
         var _loc2_:String = null;
         param1.stopImmediatePropagation();
         switch(param1.keyCode)
         {
            case 38:
               _loc2_ = MsgSendCollProxy(facade.retrieveProxy(MsgSendCollProxy.NAME)).getPreMessage();
               _loc2_ && ChatPanel(viewComponent).setChatInfo(_loc2_);
               break;
            case 40:
               _loc2_ = MsgSendCollProxy(facade.retrieveProxy(MsgSendCollProxy.NAME)).getNextMessage();
               _loc2_ && ChatPanel(viewComponent).setChatInfo(_loc2_);
         }
      }
      
      private function timerChangeHandler(param1:TimerEvent) : void
      {
         var _loc2_:Number = Number(TimeManager.getInstance().getTime());
         if((_loc2_ - this.startTime) / 1000 >= this.SHOWITEM_TIME)
         {
            this.showItemTimer.stop();
            this.showItemTimer.reset();
            this.startTime = 0;
         }
      }
      
      private function openGMHandler(param1:Event) : void
      {
         Config.gm = false;
         sendNotification(NoticeConst.HANDLE_MODULE,new ModuleParams(ModuleName.module_GM,ModuleParams.act_Open));
      }
      
      private function openHornHandler(param1:Event) : void
      {
         if(!this.canSayInWorldAndHorn())
         {
            return;
         }
         var _loc2_:ModuleParams = new ModuleParams(ModuleName.module_BoardHornInput);
         sendNotification(NoticeConst.HANDLE_MODULE,_loc2_);
      }
      
      private function changeChannelHandler(param1:DataEvent) : void
      {
         this.freshContentTime.stop();
         this.refreshMsgInfo(param1.data);
         this.freshContentTime.reset();
         this.freshContentTime.start();
      }
      
      private function canSayInWorldAndHorn() : Boolean
      {
         if(!Environment.loadingParams.hasOwnProperty("openDateTime"))
         {
            return false;
         }
         var _loc1_:int = int(MainData.getInstance().groupData.roleModle.level);
         var _loc2_:Number = Number(TimeManager.getInstance().getTime());
         var _loc3_:Array = Environment.loadingParams.openDateTime.toString().split("-");
         var _loc4_:Number = 1440 * 3600000 + new Date(_loc3_[0],_loc3_[1] - 1,_loc3_[2],_loc3_[3],_loc3_[4],_loc3_[5]).time;
         if(_loc2_ >= _loc4_)
         {
            if(_loc1_ >= 38)
            {
               return true;
            }
            sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":StringUtil.substitute(Globalization.getString("chat.45"),38),
               "textFormat":TextFormatLib.format_0xFF0000_12px,
               "point":new Point(50,480)
            });
            return false;
         }
         if(_loc1_ < 20)
         {
            sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":StringUtil.substitute(Globalization.getString("chat.45"),20),
               "textFormat":TextFormatLib.format_0xFF0000_12px,
               "point":new Point(50,480)
            });
            return false;
         }
         return true;
      }
      
      private function refreshMsgInfo(param1:String, param2:Boolean = false) : void
      {
         var _loc3_:MsgReceiveCollProxy = MsgReceiveCollProxy(facade.retrieveProxy(MsgReceiveCollProxy.NAME));
         var _loc4_:MessageCollection = _loc3_.getMsgListByChannel(param1);
         if(param2 && !_loc4_.hasNewMsg)
         {
            return;
         }
         _loc4_.hasNewMsg = false;
         ChatPanel(viewComponent).setChatContent(_loc4_.getMessageList());
      }
      
      private function onLink(param1:TextEvent) : void
      {
         var data:Array = null;
         var info:String = null;
         var pos:Point = null;
         var uid:int = 0;
         var mp:ModuleParams = null;
         var needTimer:int = 0;
         var mapId:int = 0;
         var infos:Array = null;
         var mps:ModuleParams = null;
         var itemInfo:String = null;
         var byteArr:ByteArray = null;
         var dt:Object = null;
         var item:Item = null;
         var curStr:String = null;
         var dayStarTime:String = null;
         var dayEndTime:String = null;
         var curStart:Number = NaN;
         var curEnd:Number = NaN;
         var nowTime:Number = NaN;
         var grapObj:Object = null;
         var tempID:int = 0;
         var temp:IBasicInterface = null;
         var xml:* = undefined;
         var i:int = 0;
         var n:String = null;
         var curid:int = 0;
         var level:int = 0;
         var strT:String = null;
         var event:TextEvent = param1;
         var type:String = event.text.split("_")[0];
         info = event.text.split("_")[1];
         var server:int = int(event.text.split("_")[2]);
         switch(type)
         {
            case TextLayoutManager.LINK_USER:
               if(int(info) == MainData.getInstance().userData.uid)
               {
                  return;
               }
               pos = new Point(ChatPanel(viewComponent).stage.mouseX + 10,ChatPanel(viewComponent).stage.mouseY);
               MenuInfo.show(pos.x,pos.y,int(info),null,"",server);
               break;
            case TextLayoutManager.LINK_ITEM:
               this.iconMCPoint = new Point(ChatPanel(viewComponent).width,ChatPanel(viewComponent).stage.mouseY + 5);
               if(int(info) == 0)
               {
                  tempID = int(event.text.split("_")[2]);
                  temp = ItemManager.getInstance().getItemTemplate(tempID.toString());
                  this.showItemInfo(null,temp);
                  return;
               }
               sendNotification(NoticeConst.CS_ITEMINFO,int(info));
               break;
            case TextLayoutManager.LINK_HERO:
               uid = int(event.text.split("_")[2]);
               sendNotification(NoticeConst.CS_GETHEROINFO,[int(info),uid]);
               break;
            case TextLayoutManager.LINK_BATTLE:
               if(CardManager.getInstance().myself.currentState == GamesterStates.BEGIN)
               {
                  break;
               }
               if(CardManager.getInstance().myself.currentState == GamesterStates.PREPARE)
               {
                  break;
               }
               sendNotification(NoticeConst.CS_PLAY_BATTLE_RECORD,event.text.replace(type + "_",""));
               break;
            case TextLayoutManager.LINK_BASEHERO:
               mp = new ModuleParams(ModuleName.module_heroInfoModule,ModuleParams.act_Open);
               mp.isCenter = true;
               mp.isModel = false;
               mp.data = int(info);
               sendNotification(NoticeConst.HANDLE_MODULE,mp);
               break;
            case TextLayoutManager.LINK_TEAM:
               needTimer = 0;
               mapId = int(GlobalDataManager.instance.heroInfo.mapid);
               for each(xml in XmlManager.abyss_room.abyss_room)
               {
                  if(int(xml.@townId) == mapId)
                  {
                     AppFacade.instance.sendNotification(NoticeConst.POP_TEXT_TIPS,{
                        "text":Globalization.getString("townteamfight.33"),
                        "textFormat":TextFormatLib.format_0xFF0000_14px
                     });
                     return;
                  }
               }
               if(TeamTools.checkTeamModuleOpen())
               {
                  return;
               }
               infos = info.split("|");
               if(infos[2] == MainData.getInstance().userData.uid)
               {
                  return;
               }
               if(MainData.getInstance().userData.autoJoinTeamLock)
               {
                  return;
               }
               if(ModuleManager.instance.chkModuleIsOpen(ModuleName.TEAM_CHALLENGE_TEAM_OPERATION_MODULE))
               {
                  sendNotification(NoticeConst.HANDLE_MODULE,new ModuleParams(ModuleName.TEAM_CHALLENGE_TEAM_OPERATION_MODULE,ModuleParams.act_Close));
                  needTimer = 500;
               }
               if(ModuleManager.instance.chkModuleIsOpen(ModuleName.module_Team))
               {
                  sendNotification(NoticeConst.HANDLE_MODULE,new ModuleParams(ModuleName.module_Team,ModuleParams.act_Close));
               }
               if(ModuleManager.instance.chkModuleIsOpen(ModuleName.module_ActivityTeamChooserWindow))
               {
                  sendNotification(NoticeConst.HANDLE_MODULE,new ModuleParams(ModuleName.module_ActivityTeamChooserWindow,ModuleParams.act_Close));
               }
               if(ModuleManager.instance.chkModuleIsOpen(ModuleName.module_CopyLegionChoose))
               {
                  sendNotification(NoticeConst.HANDLE_MODULE,new ModuleParams(ModuleName.module_CopyLegionChoose,ModuleParams.act_Close));
               }
               MainData.getInstance().userData.autoJoinTeamLock = true;
               mps = new ModuleParams(infos[0],ModuleParams.act_Open);
               mps.isCenter = true;
               mps.isModel = false;
               mps.data = {
                  "autoJoinRoomId":int(infos[1]),
                  "autoJoinTeamId":int(infos[2])
               };
               if(needTimer == 0)
               {
                  sendNotification(NoticeConst.HANDLE_MODULE,mps);
               }
               else
               {
                  setTimeout(function():void
                  {
                     sendNotification(NoticeConst.HANDLE_MODULE,mps);
                  },needTimer);
               }
               break;
            case TextLayoutManager.LINK_ITEMINFO:
               itemInfo = info;
               byteArr = new ByteArray();
               i = 0;
               while(i < itemInfo.length)
               {
                  n = itemInfo.charAt(i) + itemInfo.charAt(i + 1);
                  byteArr[i / 2] = parseInt(n,16);
                  i += 2;
               }
               byteArr.position = 0;
               dt = byteArr.readObject();
               item = ItemFactory.creatItem(dt,false,false);
               this.iconMCPoint = new Point(ChatPanel(viewComponent).width,ChatPanel(viewComponent).stage.mouseY + 5);
               this.showItemInfo(item,item.template);
               break;
            case TextLayoutManager.LINK_NOTIFICATION:
               info = event.text.replace(/notification\_/,"");
               sendNotification(info);
               break;
            case TextLayoutManager.LINK_MODULE:
               info = event.text.replace(/module\_/,"");
               if(info == ModuleName.BLOODY_BATTLE_PREPARE_TEAM_MODULE)
               {
                  if(TeamTools.checkTeamModuleOpen())
                  {
                     return;
                  }
                  if(!MainData.getInstance().openSwitchData.isAlreadyOpen(OpenSwitchEnum.step50))
                  {
                     AppFacade.instance.sendNotification(NoticeConst.POP_TEXT_TIPS,{
                        "text":Globalization.getString("BloodyBattle.37"),
                        "textFormat":TextFormatLib.format_0xFF0000_14px
                     });
                     return;
                  }
               }
               if(info == ModuleName.ATTACK_ON_GENERALS_TEAM_MODULE)
               {
                  if(TeamTools.checkTeamModuleOpen())
                  {
                     return;
                  }
                  if(!MainData.getInstance().openSwitchData.isAlreadyOpen(OpenSwitchEnum.step52))
                  {
                     AppFacade.instance.sendNotification(NoticeConst.POP_TEXT_TIPS,{
                        "text":Globalization.getString("BloodyBattle.37"),
                        "textFormat":TextFormatLib.format_0xFF0000_14px
                     });
                     return;
                  }
                  GameScene.enterScene(GameScene.ATTACK_ON_GENERALS_TEAM_MODULE);
                  return;
               }
               if(info == ModuleName.CROSS_SERVER_TEAMCOMP_MODULE)
               {
                  if(TeamTools.checkTeamModuleOpen())
                  {
                     return;
                  }
                  if(MainData.getInstance().teamChallengeData.isJoin)
                  {
                     AppFacade.instance.sendNotification(NoticeConst.POP_TEXT_TIPS,{
                        "text":Globalization.getString("crossServerTeam.9"),
                        "textFormat":TextFormatLib.format_0xFF0000_14px
                     });
                     return;
                  }
                  curid = int(MainData.getInstance().teamChallengeData.id);
                  level = int(XmlManager.teamConquest.teamConquest.(@id == curid)[0].@level);
                  if(MainData.getInstance().groupData.roleModle.level < level)
                  {
                     strT = StringUtil.substitute(Globalization.getString("crossServerTeam.23"),level);
                     AppFacade.instance.sendNotification(NoticeConst.POP_TEXT_TIPS,{
                        "text":strT,
                        "textFormat":TextFormatLib.format_0xFF0000_14px
                     });
                     return;
                  }
               }
               openModule(info);
               break;
            case TextLayoutManager.LINK_MODULE_PARAMETERS:
               data = info.split("|");
               if(data[0] == ModuleName.TEAM_CHALLENGE_TEAM_OPERATION_MODULE)
               {
                  if(TeamTools.checkTeamModuleOpen())
                  {
                     return;
                  }
                  ModuleData.abyssCopysCS(data[1]);
               }
               break;
            case TextLayoutManager.LINK_MODULE_REDPAPER_WITHPARAMETERS:
               curStr = MainData.getInstance().userData.redPaperOpenEndTimeStr;
               dayStarTime = (curStr.split("|") as Array)[0];
               dayEndTime = (curStr.split("|") as Array)[1];
               curStart = Number(StringToDate.praseTimeStrToNum(dayStarTime));
               curEnd = Number(StringToDate.praseTimeStrToNum(dayEndTime));
               nowTime = Number(TimeManager.getInstance().getTime());
               if(nowTime > curStart && nowTime < curEnd)
               {
                  data = event.text.split("_");
                  grapObj = new Object();
                  grapObj.redId = data[2];
                  grapObj.redLocation = data[3];
                  grapObj.redType = data[4];
                  sendNotification(NoticeConst.CS_GRAP_REDPAPER,grapObj);
                  break;
               }
               AppFacade.instance.sendNotification(NoticeConst.POP_TEXT_TIPS,{
                  "text":Globalization.getString("redPaper.32"),
                  "textFormat":TextFormatLib.red_12px
               });
               return;
         }
      }
      
      private function showItemInfo(param1:Item, param2:IBasicInterface) : void
      {
         if(param2 is Template_Treasure && Template_Treasure(param2).suit_id > 0)
         {
            IconInfoMC.setContrastObjectContent([{
               "txt":"",
               "temp":param2,
               "item":param1,
               "close":true
            },{
               "txt":"",
               "temp":param2,
               "item":param1,
               "append":true
            }]);
            IconInfoMC.showInfoMcs(this.iconMCPoint,20);
         }
         else if(param2 is Template_Equipment && Template_Equipment(param2).suit_id > 0)
         {
            IconInfoMC.setContrastObjectContent([{
               "txt":"",
               "temp":param2,
               "item":param1,
               "close":true
            },{
               "txt":"",
               "temp":param2,
               "item":param1,
               "append":true
            }]);
            IconInfoMC.showInfoMcs(this.iconMCPoint,20);
         }
         else
         {
            IconInfoMC.setContent(param2,param1,180,true);
            IconInfoMC.show(this.iconMCPoint,20);
         }
      }
      
      private function sendMsgHandler(param1:SendMessageEvent) : void
      {
         var id:int;
         var sendMsg:MessageSend = null;
         var getUid:Function = null;
         var event:SendMessageEvent = param1;
         getUid = function(param1:int):void
         {
            if(param1 == 0)
            {
               sendNotification(NoticeConst.POP_TEXT_TIPS,{
                  "text":Globalization.getString("chat.7"),
                  "textFormat":TextFormatLib.format_0xFF0000_12px,
                  "point":new Point(50,480)
               });
               return;
            }
            if(param1 == MainData.getInstance().userData.uid)
            {
               sendNotification(NoticeConst.POP_TEXT_TIPS,{
                  "text":Globalization.getString("chat.12"),
                  "textFormat":TextFormatLib.format_0xFF0000_12px,
                  "point":new Point(50,480)
               });
               return;
            }
            sendMsg.target = param1.toString();
            timerMap[sendMsg.sendChannel].reset();
            timerMap[sendMsg.sendChannel].start();
            startTimeMap[sendMsg.sendChannel] = TimeManager.getInstance().getTime();
            sendNotification(NoticeConst.CS_CHAT_SENDMSG,sendMsg);
         };
         if(MainData.getInstance().userData.ban_chat_time * 1000 > TimeManager.getInstance().getTime())
         {
            sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":Globalization.getString("chat.13"),
               "textFormat":TextFormatLib.format_0xFF0000_12px,
               "point":new Point(50,480)
            });
            return;
         }
         sendMsg = event.sendMsg;
         if(Boolean(this.timerMap[sendMsg.sendChannel]) && TimeManager.getInstance().getTime() - this.startTimeMap[sendMsg.sendChannel] < this.timeSpaceMap[sendMsg.sendChannel])
         {
            sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":Globalization.getString("chat.4"),
               "textFormat":TextFormatLib.format_0xFF0000_12px,
               "point":new Point(50,480)
            });
            return;
         }
         if(sendMsg.sendChannel == ChannelLib.CHANNEL_GUILD)
         {
            if(MainData.getInstance().userData.guild_id == 0)
            {
               sendNotification(NoticeConst.POP_TEXT_TIPS,{
                  "text":Globalization.getString("chat.5"),
                  "textFormat":TextFormatLib.format_0xFF0000_12px,
                  "point":new Point(50,480)
               });
               return;
            }
         }
         if(sendMsg.sendChannel == ChannelLib.CHANNEL_GROUP)
         {
            if(MainData.getInstance().userData.group_id == 0)
            {
               sendNotification(NoticeConst.POP_TEXT_TIPS,{
                  "text":Globalization.getString("chat.11"),
                  "textFormat":TextFormatLib.format_0xFF0000_12px,
                  "point":new Point(50,480)
               });
               return;
            }
         }
         if(sendMsg.sendChannel == ChannelLib.CHANNEL_WORLD && !this.canSayInWorldAndHorn())
         {
            return;
         }
         if(sendMsg.sendChannel == ChannelLib.CHANNEL_PRIVATE && MainData.getInstance().groupData.roleModle.level < Environment.USER_PIRATE_CHAT_LEVEL)
         {
            sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":StringUtil.substitute(Globalization.getString("chat.44"),Environment.USER_PIRATE_CHAT_LEVEL),
               "textFormat":TextFormatLib.format_0xFF0000_12px,
               "point":new Point(50,480)
            });
            return;
         }
         if(!ElvesManager.getInstance().isOpenFace())
         {
            sendMsg.checkQiaobaMeg();
         }
         if(sendMsg.sendChannel != ChannelLib.CHANNEL_PRIVATE)
         {
            this.timerMap[sendMsg.sendChannel] && this.timerMap[sendMsg.sendChannel].reset();
            this.timerMap[sendMsg.sendChannel] && this.timerMap[sendMsg.sendChannel].start();
            this.timerMap[sendMsg.sendChannel] && (this.startTimeMap[sendMsg.sendChannel] = TimeManager.getInstance().getTime());
            sendNotification(NoticeConst.CS_CHAT_SENDMSG,sendMsg);
            return;
         }
         if(sendMsg.target == "")
         {
            sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":Globalization.getString("chat.6"),
               "textFormat":TextFormatLib.format_0xFF0000_12px,
               "point":new Point(50,480)
            });
            return;
         }
         id = int(UserBaseInfoGroup.instance.getUIDByUName(sendMsg.target));
         if(id)
         {
            if(id == MainData.getInstance().userData.uid)
            {
               sendNotification(NoticeConst.POP_TEXT_TIPS,{
                  "text":Globalization.getString("chat.12"),
                  "textFormat":TextFormatLib.format_0xFF0000_12px,
                  "point":new Point(50,480)
               });
               return;
            }
            sendMsg.target = id.toString();
            this.timerMap[sendMsg.sendChannel].reset();
            this.timerMap[sendMsg.sendChannel].start();
            this.startTimeMap[sendMsg.sendChannel] = TimeManager.getInstance().getTime();
            sendNotification(NoticeConst.CS_CHAT_SENDMSG,sendMsg);
         }
         else
         {
            sendNotification(NoticeConst.CS_USER_GETUSERID,{
               "name":sendMsg.target,
               "callBack":getUid
            });
         }
      }
      
      override public function onRegister() : void
      {
         facade.registerCommand(NoticeConst.CS_HORN_SENDMSG,HornCommand);
         facade.registerCommand(NoticeConst.CS_CARD_HORN,HornCommand);
         facade.registerCommand(NoticeConst.CS_CHAT_SENDMSG,ChatCommand);
         facade.registerCommand(NoticeConst.CS_ITEMINFO,ItemInfoCommand);
         facade.registerCommand(NoticeConst.CS_GRAP_REDPAPER,HornCommand);
         facade.registerCommand(NoticeConst.CS_ANNOUNCE_GETINFOS,AnnounceCommand);
         facade.registerProxy(new ItemInfoProxy());
         facade.registerProxy(new MsgSendCollProxy());
         facade.registerProxy(new NetConnectProxy());
      }
      
      override public function onRemove() : void
      {
         facade.removeCommand(NoticeConst.CS_CHAT_SENDMSG);
         facade.removeCommand(NoticeConst.CS_ITEMINFO);
         facade.removeProxy(MsgSendCollProxy.NAME);
         facade.removeProxy(ItemInfoProxy.NAME);
         facade.removeCommand(NoticeConst.CS_ANNOUNCE_GETINFOS);
         facade.removeCommand(NoticeConst.CS_GRAP_REDPAPER);
         facade.removeProxy(NetConnectProxy.NAME);
      }
      
      override public function listNotificationInterests() : Array
      {
         return [NoticeConst.CHAT_REFRESH_CHANNELNSG,NoticeConst.CHAT_SHOWITEM,NoticeConst.CHAT_SHOWHERO,NoticeConst.CHAT_SHOWBATTLE,NoticeConst.SC_ITEMINFO,NoticeConst.CHAT_PRIVATECHAT,NoticeConst.CHAT_SENDMSG,NoticeConst.HIDE_CHAT_PANEL,NoticeConst.STAGE_RESIZE,NoticeConst.SC_GM_GETQUESTION,NoticeConst.SHOW_CHAT_PANEL,NoticeConst.ENTER_CARD_HORN,NoticeConst.EXIT_CARD_HORN,NoticeConst.CHAT_INPUT_SET_FOCUS,NoticeConst.CS_PIRATE_ARENA_STATE,NoticeConst.BLACK_SHOP_SHOW_MSG,NoticeConst.TO_COUNT_TIMER_UNDERGROUND];
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         var _loc3_:Object = null;
         var _loc4_:MessageSend = null;
         var _loc5_:String = null;
         var _loc6_:String = null;
         var _loc7_:MessageSend = null;
         var _loc8_:Item = null;
         var _loc9_:String = null;
         var _loc10_:MessageSend = null;
         var _loc11_:HeroData = null;
         var _loc12_:MessageSend = null;
         var _loc13_:Object = null;
         var _loc14_:Item = null;
         var _loc15_:int = 0;
         var _loc16_:String = null;
         var _loc17_:Object = null;
         var _loc18_:MsgReceiveCollProxy = null;
         var _loc19_:Object = null;
         var _loc20_:MsgReceiveCollProxy = null;
         var _loc21_:Number = NaN;
         var _loc22_:int = 0;
         var _loc23_:MessageReceive = null;
         var _loc24_:MessageReceive = null;
         var _loc2_:String = MainData.getInstance().userData.uname;
         switch(param1.getName())
         {
            case NoticeConst.SC_GM_GETQUESTION:
               if(Config.gm)
               {
                  this.tweenToBig(ChatPanel(viewComponent)._chatMc.btn_gm);
               }
               break;
            case NoticeConst.CHAT_SENDMSG:
               ChatPanel(viewComponent)._chatMc.btn_all.dispatchEvent(new MouseEvent(MouseEvent.CLICK,true,true));
               _loc3_ = param1.getBody();
               _loc4_ = new MessageSend();
               _loc4_.messageText = _loc3_.msg;
               _loc4_.sendChannel = _loc3_.channel;
               if(_loc3_.hasOwnProperty("ignore"))
               {
                  _loc4_.ignore = _loc3_.ignore;
               }
               _loc4_.target = "";
               this.sendMsgHandler(new SendMessageEvent(SendMessageEvent.SENDMSG,_loc4_));
               break;
            case NoticeConst.CHAT_REFRESH_CHANNELNSG:
               _loc5_ = String(param1.getBody());
               _loc6_ = ChatPanel(viewComponent).currentChannel;
               if(_loc5_ == ChannelLib.CHANNEL_PRIVATE && _loc6_ != ChannelLib.CHANNEL_PRIVATE)
               {
                  this.tweenToBig(ChatPanel(viewComponent)._chatMc.btn_chat);
               }
               break;
            case NoticeConst.CHAT_SHOWITEM:
               if(this.showItemTimer.running)
               {
                  _loc21_ = Number(TimeManager.getInstance().getTime());
                  _loc22_ = Math.ceil((this.SHOWITEM_TIME * 1000 - (_loc21_ - this.startTime)) / 1000);
                  sendNotification(NoticeConst.POP_TEXT_TIPS,{
                     "text":StringUtil.substitute(Globalization.getString("chat.3"),_loc22_),
                     "textFormat":TextFormatLib.format_0xFF0000_12px
                  });
                  return;
               }
               this.showItemTimer.start();
               this.startTime = TimeManager.getInstance().getTime();
               _loc7_ = new MessageSend();
               _loc8_ = param1.getBody() as Item;
               _loc9_ = MessageReceive.getItemColorName(_loc8_.template.id);
               _loc7_.messageText = StringUtil.substitute(Globalization.getString("chat.8"),TextLayoutManager.LINK_ITEM,_loc8_.item_id,_loc9_);
               _loc7_.sendChannel = ChatPanel(viewComponent).currentSayChannel;
               _loc7_.target = ChatPanel(viewComponent)._chatMc.chatUser.text;
               _loc7_.ignore = true;
               this.sendMsgHandler(new SendMessageEvent(SendMessageEvent.SENDMSG,_loc7_));
               break;
            case NoticeConst.CHAT_SHOWHERO:
               _loc10_ = new MessageSend();
               _loc11_ = param1.getBody() as HeroData;
               _loc10_.messageText = StringUtil.substitute(Globalization.getString("chat.9"),TextLayoutManager.LINK_HERO,_loc11_.hid + "_" + MainData.getInstance().userData.uid,"<font color=\'#00ff00\'>" + _loc11_.name + "</font>");
               _loc10_.sendChannel = ChatPanel(viewComponent).currentSayChannel;
               _loc10_.target = ChatPanel(viewComponent)._chatMc.chatUser.text;
               _loc10_.ignore = true;
               this.sendMsgHandler(new SendMessageEvent(SendMessageEvent.SENDMSG,_loc10_));
               break;
            case NoticeConst.CHAT_SHOWBATTLE:
               _loc12_ = new MessageSend();
               _loc13_ = param1.getBody();
               _loc12_.messageText = "<font color=\'#00ff00\'>" + StringUtil.substitute(Globalization.getString("chat.10"),TextLayoutManager.LINK_BATTLE,_loc13_.id,_loc13_.src,_loc13_.target) + "</font>";
               _loc12_.sendChannel = ChatPanel(viewComponent).currentSayChannel;
               _loc12_.target = ChatPanel(viewComponent)._chatMc.chatUser.text;
               _loc12_.ignore = true;
               this.sendMsgHandler(new SendMessageEvent(SendMessageEvent.SENDMSG,_loc12_));
               break;
            case NoticeConst.SC_ITEMINFO:
               _loc14_ = param1.getBody() as Item;
               if(_loc14_ == null)
               {
                  break;
               }
               this.showItemInfo(_loc14_,_loc14_.template);
               break;
            case NoticeConst.CHAT_PRIVATECHAT:
               _loc13_ = param1.getBody();
               _loc15_ = int(_loc13_[0]);
               _loc16_ = _loc13_[1];
               if(!UserBaseInfoGroup.instance.getUNameByUID(_loc15_))
               {
                  UserBaseInfoGroup.instance.addUserBaseInfo(_loc15_,_loc16_);
               }
               ChatPanel(viewComponent).privateChat(_loc15_,_loc16_);
               break;
            case NoticeConst.HIDE_CHAT_PANEL:
               ChatPanel(viewComponent)._chatMc.btn_close.dispatchEvent(new MouseEvent(MouseEvent.CLICK));
               break;
            case NoticeConst.SHOW_CHAT_PANEL:
               if(ChatPanel(viewComponent)._chatMc.btn_open.visible)
               {
                  ChatPanel(viewComponent)._chatMc.btn_open.dispatchEvent(new MouseEvent(MouseEvent.CLICK));
               }
               break;
            case NoticeConst.STAGE_RESIZE:
               ChatPanel(viewComponent).y = Core.stgH;
               break;
            case NoticeConst.ENTER_CARD_HORN:
               ChatPanel(viewComponent)._chatMc.btn_horn.setToolTip(Globalization.getString("horn.18"),"rightMiddle");
               ChatPanel(viewComponent)._chatMc.btn_horn.setSkins(UIManager.getMultiUISkin("CardHornBtn"));
               break;
            case NoticeConst.EXIT_CARD_HORN:
               ChatPanel(viewComponent)._chatMc.btn_horn.setToolTip(Globalization.getString("horn.12"),"rightMiddle");
               ChatPanel(viewComponent)._chatMc.btn_horn.setSkins(UIManager.getMultiUISkin("HornEnterBtn"));
               break;
            case NoticeConst.CHAT_INPUT_SET_FOCUS:
               ChatPanel(viewComponent).setInputFocus();
               break;
            case NoticeConst.CS_PIRATE_ARENA_STATE:
               if(param1.getBody())
               {
                  ChatPanel(viewComponent)._chatMc.btn_horn.visible = false;
               }
               else
               {
                  ChatPanel(viewComponent)._chatMc.btn_horn.visible = true;
               }
               break;
            case NoticeConst.BLACK_SHOP_SHOW_MSG:
               _loc17_ = param1.getBody();
               _loc18_ = MsgReceiveCollProxy(facade.retrieveProxy(MsgReceiveCollProxy.NAME));
               if(_loc18_)
               {
                  _loc23_ = new MessageReceive(_loc17_);
                  _loc18_.setReceiveMessage(_loc23_);
               }
               break;
            case NoticeConst.TO_COUNT_TIMER_UNDERGROUND:
               _loc19_ = param1.getBody();
               _loc20_ = MsgReceiveCollProxy(facade.retrieveProxy(MsgReceiveCollProxy.NAME));
               if(_loc20_)
               {
                  _loc24_ = new MessageReceive(_loc19_);
                  _loc20_.setReceiveMessage(_loc24_);
               }
         }
      }
      
      override protected function dataSource() : Array
      {
         return [MainData.getInstance().userData];
      }
      
      private function tweenToBig(param1:DisplayObject) : void
      {
         TweenMax.to(param1,0.3,{
            "glowFilter":{
               "color":16776960,
               "inner":true,
               "alpha":1,
               "blurX":8,
               "blurY":8,
               "strength":3
            },
            "onComplete":this.tweenToSmall,
            "onCompleteParams":[param1]
         });
      }
      
      private function tweenToSmall(param1:DisplayObject) : void
      {
         TweenMax.to(param1,0.3,{
            "glowFilter":{
               "inner":true,
               "blurX":2,
               "blurY":2
            },
            "onComplete":this.tweenToBig,
            "onCompleteParams":[param1]
         });
      }
   }
}

