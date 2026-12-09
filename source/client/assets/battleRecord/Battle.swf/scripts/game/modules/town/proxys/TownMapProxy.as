package game.modules.town.proxys
{
   import flash.geom.Point;
   import flash.utils.Dictionary;
   import flash.utils.setTimeout;
   import game.core.scene.GameScene;
   import game.data.MainData;
   import game.data.ModuleData;
   import game.manager.GlobalDataManager;
   import game.manager.XmlManager;
   import game.model.player.PlayerInfo;
   import game.modules.mainUI.data.NoticeInfoLib;
   import game.modules.town.MapId;
   import game.modules.town.TownUtil;
   import game.mvc.NoticeConst;
   import game.mvc.module.ModuleName;
   import game.mvc.module.ModuleParams;
   import game.net.BabelTimeSocket;
   import game.net.NetConst;
   import game.net.SocketCallback;
   import game.net.SocketDataEvent;
   import org.puremvc.as3.patterns.proxy.Proxy;
   import util.Globalization;
   import util.time.TimeManager;
   
   public class TownMapProxy extends Proxy
   {
      
      public static var NAME:String = "Town_TownMapProxy";
      
      public static var moving:Boolean = false;
      
      private var _townTeamUsers:Array;
      
      private var _townTeamLeaderId:int = 0;
      
      private var _townTeamMyData:Object;
      
      private const _townTeamUsersHash:Dictionary = new Dictionary();
      
      private const _townTeamMsgs:Array = [];
      
      private const _townTeamNewChats:Array = [];
      
      private var _canMoving:Boolean = true;
      
      private var isFirstLogin:Boolean = true;
      
      private var townTeamLeverTimerId:uint;
      
      public function TownMapProxy()
      {
         super(NAME);
         BabelTimeSocket.getInstance().regCallback(NetConst.RE_USER_CHECKENTER,this.checkEnter);
         BabelTimeSocket.getInstance().regCallback(NetConst.RE_GUILD_GETGUILDANDMEMBERINFO + "entercheck",this.reCheckClub);
         BabelTimeSocket.getInstance().regCallback(NetConst.RE_TOWN_HIDE,this.retownHide);
         BabelTimeSocket.getInstance().regCallback(NetConst.RE_USER_GETSETTINGS + "vis",this.returngetSettings);
         BabelTimeSocket.getInstance().regCallback(NetConst.RE_USER_SETVISIBLECOUNT,this.retownVisibleCount);
         BabelTimeSocket.getInstance().regCallback(NetConst.RE_TOWN_TEAM_SENDMSG,this.onSend);
         BabelTimeSocket.getInstance().regCallback(NetConst.SC_TOWN_TEAM_SENDMSG,this.scSend);
         BabelTimeSocket.getInstance().regCallback(NetConst.CS_DISMISS,this.onDisMiss);
      }
      
      private function onDisMiss(param1:SocketDataEvent) : void
      {
         if(GameScene.getCurrentScene() != GameScene.CLUB)
         {
            return;
         }
         sendNotification(NoticeConst.ENTER_TOWN);
      }
      
      public function get canMoving() : Boolean
      {
         return this._canMoving;
      }
      
      public function set canMoving(param1:Boolean) : void
      {
         this._canMoving = param1;
      }
      
      public function get townTeamNewChats() : Array
      {
         return this._townTeamNewChats;
      }
      
      public function get townTeamMsgs() : Array
      {
         return this._townTeamMsgs;
      }
      
      public function get townTeamUsersHash() : Dictionary
      {
         return this._townTeamUsersHash;
      }
      
      public function get townTeamMyData() : Object
      {
         return this._townTeamMyData;
      }
      
      public function set townTeamMyData(param1:Object) : void
      {
         this._townTeamMyData = param1;
      }
      
      public function get townTeamLeaderId() : int
      {
         return this._townTeamLeaderId;
      }
      
      public function set townTeamLeaderId(param1:int) : void
      {
         this._townTeamLeaderId = param1;
      }
      
      public function get townTeamUsers() : Array
      {
         return this._townTeamUsers;
      }
      
      public function set townTeamUsers(param1:Array) : void
      {
         this._townTeamUsers = param1;
      }
      
      private function returngetSettings(param1:SocketDataEvent) : void
      {
         MapId.showHeroCount = int(param1.data.visible_type);
         sendNotification(NoticeConst.SC_TOWN_HIDE);
         sendNotification(NoticeConst.SOUND_INIT,param1.data.mute == 0);
      }
      
      public function setVisibleCount(param1:int) : void
      {
         BabelTimeSocket.getInstance().sendMessage(NetConst.CS_USER_SETVISIBLECOUNT,new SocketCallback(NetConst.RE_USER_SETVISIBLECOUNT,[param1]),param1);
      }
      
      public function getSettings() : void
      {
         BabelTimeSocket.getInstance().sendMessage(NetConst.CS_USER_GETSETTINGS,new SocketCallback(NetConst.RE_USER_GETSETTINGS + "vis"));
      }
      
      private function retownVisibleCount(param1:SocketDataEvent) : void
      {
         sendNotification(NoticeConst.POP_TEXT_TIPS,{"text":Globalization.getString("Gl.87")});
         MapId.showHeroCount = int(param1.callbackParames[0]);
         sendNotification(NoticeConst.SC_TOWN_HIDE);
      }
      
      private function retownHide(param1:SocketDataEvent) : void
      {
         sendNotification(NoticeConst.POP_TEXT_TIPS,{"text":Globalization.getString("Gl.87")});
         var _loc2_:Boolean = Boolean(param1.callbackParames[0]);
         MapId.showHeroForServer = _loc2_;
         sendNotification(NoticeConst.SC_TOWN_HIDE);
      }
      
      public function townHide(param1:Boolean) : void
      {
         BabelTimeSocket.getInstance().sendMessage(NetConst.CS_TOWN_HIDE,new SocketCallback(NetConst.RE_TOWN_HIDE,[param1]),!param1);
      }
      
      private function reCheckClub(param1:SocketDataEvent) : void
      {
         MainData.getInstance().userData.guild_id = param1.data.guild_id;
         if(!MainData.getInstance().userData.guild_id)
         {
            sendNotification(NoticeConst.POP_TEXT_TIPS,{"text":Globalization.getString("Gl.86")});
            return;
         }
         sendNotification(NoticeConst.ENTER_CLUBNOW);
      }
      
      public function checkClub() : void
      {
         BabelTimeSocket.getInstance().sendMessage(NetConst.CS_GUILD_GETGUILDANDMEMBERINFO,new SocketCallback(NetConst.RE_GUILD_GETGUILDANDMEMBERINFO + "entercheck"));
      }
      
      private function checkEnter(param1:SocketDataEvent) : void
      {
         if(param1.error != "ok")
         {
            trace(param1.error,"检测进入城镇返回");
            return;
         }
         this.nowEnterTown(param1.callbackParames[0]);
         if(this.isFirstLogin)
         {
            this.getIntegralInfo();
            this.notReadMailNum();
         }
      }
      
      public function getIntegralInfo() : void
      {
         BabelTimeSocket.getInstance().regCallback(NetConst.RE_INTEGRAL_INFO,this.getIntegralHandler);
         BabelTimeSocket.getInstance().sendMessage(NetConst.CS_INTEGRAL_INFO,new SocketCallback(NetConst.RE_INTEGRAL_INFO));
      }
      
      private function getIntegralHandler(param1:SocketDataEvent) : void
      {
         var _loc2_:Object = null;
         BabelTimeSocket.getInstance().removeCallback(NetConst.RE_INTEGRAL_INFO,this.getIntegralHandler);
         for each(_loc2_ in param1.data)
         {
            if(_loc2_.canrecieve)
            {
               sendNotification(NoticeConst.TO_ADD_INTEGRALBACK_ICON,NoticeInfoLib.INTEGRAL_BACK);
               break;
            }
         }
      }
      
      public function notReadMailNum() : void
      {
         BabelTimeSocket.getInstance().regCallback(NetConst.RE_MAILNUM_NOTREAD,this.mailNotReadHandler);
         BabelTimeSocket.getInstance().sendMessage(NetConst.CS_MAILNUM_NOTREAD,new SocketCallback(NetConst.RE_MAILNUM_NOTREAD));
      }
      
      public function mailNotReadHandler(param1:SocketDataEvent) : void
      {
         var _loc2_:int = 0;
         if(param1.data != 0)
         {
            _loc2_ = int(param1.data);
         }
         sendNotification(NoticeConst.CS_UNREAD_MAILNUM,{"num":_loc2_});
         this.isFirstLogin = false;
      }
      
      public function nowEnterTown(param1:int) : void
      {
         var np:Point;
         var xmlList:XMLList;
         var info:PlayerInfo = null;
         var xmlList2:XMLList = null;
         var sceneId:int = 0;
         var townid:int = param1;
         var oldTownid:int = GlobalDataManager.instance.heroInfo.mapid;
         var isSame:Boolean = oldTownid == townid;
         if(townid == MapId.hilarityMapId || townid == MapId.pirateArenaMapId)
         {
            GlobalDataManager.instance.heroInfo.mapid = townid;
         }
         else
         {
            GlobalDataManager.instance.heroInfo.mapid = MainData.getInstance().userData.last_town_id = townid;
         }
         np = isSame ? new Point(GlobalDataManager.instance.heroInfo.tx,GlobalDataManager.instance.heroInfo.ty) : TownUtil.getLoginPos(GlobalDataManager.instance.heroInfo.mapid);
         GlobalDataManager.instance.heroInfo.tx = np.x;
         GlobalDataManager.instance.heroInfo.ty = np.y;
         xmlList = XmlManager.abyss_room.abyss_room.(@townId == townid);
         if((!xmlList || xmlList.length() == 0) && Boolean(GlobalDataManager.instance.heroInfo.townTeamLastPoint))
         {
            GlobalDataManager.instance.heroInfo.tx = GlobalDataManager.instance.heroInfo.townTeamLastPoint.x;
            GlobalDataManager.instance.heroInfo.ty = GlobalDataManager.instance.heroInfo.townTeamLastPoint.y;
            GlobalDataManager.instance.heroInfo.townTeamLastPoint = null;
         }
         if(MainData.getInstance().cityData.available)
         {
            MainData.getInstance().cityData.addNewTownIDToLisit(GlobalDataManager.instance.heroInfo.mapid);
         }
         info = GlobalDataManager.instance.heroInfo;
         xmlList2 = XmlManager.abyss_room.abyss_room.(@townId == info.mapid);
         sceneId = Boolean(xmlList2) && Boolean(xmlList2.length()) ? GameScene.TOWN_FOR_TEAM : GameScene.TOWN;
         this._canMoving = true;
         GameScene.switchToScene(sceneId,{
            "townId":info.mapid,
            "tx":info.tx,
            "ty":info.ty
         });
      }
      
      public function checkEnterMap(param1:int) : void
      {
         BabelTimeSocket.getInstance().sendMessage(NetConst.CS_USER_CHECKENTER,new SocketCallback(NetConst.RE_USER_CHECKENTER,[param1]),param1);
      }
      
      public function closeTownTeamFight() : void
      {
         var _loc1_:* = undefined;
         this._townTeamUsers && (this._townTeamUsers.length = 0);
         this._townTeamLeaderId = 0;
         this._townTeamMyData = null;
         for(_loc1_ in this._townTeamUsersHash)
         {
            delete this._townTeamUsersHash[_loc1_];
         }
         this._townTeamMsgs.length = 0;
         this._townTeamNewChats.length = 0;
         GlobalDataManager.instance.heroInfo.townTeamRoomId = 0;
         ModuleData.isInAbysscopy = false;
         this.closeTownTeamFightStep2();
      }
      
      public function closeTownTeamFightStep2() : void
      {
         if(false && moving)
         {
            setTimeout(this.closeTownTeamFightStep2,64);
            return;
         }
         BabelTimeSocket.getInstance().sendMessage(NetConst.CS_TOWN_TEAM_LEAVE,new SocketCallback(NetConst.NO_NEED_RESPONSE));
         sendNotification(NoticeConst.HANDLE_MODULE,new ModuleParams(ModuleName.TOWN_TEAM_FIGHT,ModuleParams.act_Close));
         GameScene.closeScene(GameScene.TOWN_FOR_TEAM);
         sendNotification(NoticeConst.ENTER_TOWN,GlobalDataManager.instance.heroInfo.tempMapId);
      }
      
      private function scSend(param1:SocketDataEvent) : void
      {
         var _loc2_:Date = TimeManager.setTimezoneOffset(param1.data.time * 1000);
         trace("深渊消息时间是：" + param1.data.time);
         this._townTeamNewChats.push({
            "uid":param1.data.sender,
            "time":_loc2_,
            "content":param1.data.msg
         });
         sendNotification(NoticeConst.SC_TOWN_TEAM_SENDMSG);
      }
      
      private function onSend(param1:SocketDataEvent) : void
      {
         var _loc2_:Date = new Date();
         _loc2_.setTime(TimeManager.getInstance().getTime());
         this._townTeamNewChats.push({
            "uid":MainData.getInstance().userData.uid,
            "content":param1.callbackParames[0],
            "time":_loc2_
         });
         sendNotification(NoticeConst.SC_TOWN_TEAM_SENDMSG);
      }
   }
}

