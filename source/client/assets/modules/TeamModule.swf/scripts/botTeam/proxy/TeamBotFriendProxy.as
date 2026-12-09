package botTeam.proxy
{
   import game.mvc.NoticeConst;
   import game.net.BabelTimeSocket;
   import game.net.NetConst;
   import game.net.SocketCallback;
   import game.net.SocketDataEvent;
   import mmo.ext.font.TextFormatLib;
   import org.puremvc.as3.patterns.proxy.Proxy;
   import team.proxy.TeamProxy;
   import util.Globalization;
   import util.array.arrayEqual;
   
   public class TeamBotFriendProxy extends Proxy
   {
      
      public static const NAME:String = "TeamBotFriendProxy";
      
      public static var MAX_LEGION_NUM:int = 2;
      
      private const VASSAL_FULL:int = 2;
      
      private const FRIEND_FULL:int = 1;
      
      private var _maxNum:int = 2147483647;
      
      private var _state:int;
      
      private const MAX_FRIENDS:int = 2;
      
      private const MAX_VASSALS:int = 2;
      
      private var _robotMap:*;
      
      private const ITEM_NUM_PER_PAGE:int = 10;
      
      private var _maxPages:int;
      
      private var _selectedVassalList:Array;
      
      private var _selectedFriendList:Array;
      
      private var _vassalList:Array;
      
      private var _currentList:Array;
      
      private var _selectedList:Array;
      
      private var _settingList:Array;
      
      private var _currentSelectList:Array;
      
      private var _type:String;
      
      private const TYPE_FRIEND:String = "friend";
      
      private const TYPE_VASSAL:String = "vassal";
      
      public function TeamBotFriendProxy()
      {
         super(NAME);
         this._robotMap = {};
         this._selectedFriendList = [];
         this._selectedVassalList = [];
      }
      
      public function get maxNum() : int
      {
         return this._maxNum;
      }
      
      public function set maxNum(param1:int) : void
      {
         this._maxNum = param1;
      }
      
      public function set selectedFriendList(param1:Array) : void
      {
         this._selectedFriendList = param1;
      }
      
      public function get selectedFriendList() : Array
      {
         return this._selectedFriendList;
      }
      
      public function set selectedVassalList(param1:Array) : void
      {
         data.selectedVassalList = param1;
      }
      
      public function get selectedVassalList() : Array
      {
         return data.selectedVassalList;
      }
      
      public function selectRobot(param1:int) : void
      {
         if(this.isFrozen())
         {
            return;
         }
         switch(this._state)
         {
            case 0:
               if(this.isVassal(param1))
               {
                  this._selectedVassalList.push(param1);
                  if(this._selectedVassalList.length >= this.MAX_VASSALS)
                  {
                     this._state = 2;
                  }
               }
               else
               {
                  this._selectedFriendList.push(param1);
                  if(this._selectedFriendList.length >= this.MAX_FRIENDS)
                  {
                     this._state = 1;
                  }
               }
               break;
            case 1:
               if(this.isVassal(param1))
               {
                  this._selectedVassalList.push(param1);
                  if(this._selectedVassalList.length >= this.MAX_VASSALS)
                  {
                     this._state = 3;
                  }
                  break;
               }
               throw new Error("好友已经满了");
            case 2:
               this._selectedFriendList.push(param1);
               if(this._selectedFriendList.length >= this.MAX_FRIENDS)
               {
                  this._state = 3;
               }
               break;
            case 3:
         }
         if(this._selectedList.indexOf(param1) == -1)
         {
            this._selectedList.push(param1);
         }
         sendNotification(NoticeConst.SELECT_ROBOT_OK);
      }
      
      public function cancelRobot(param1:*) : void
      {
         switch(this._state)
         {
            case 0:
               if(this.isVassal(param1))
               {
                  this._selectedVassalList.splice(this._selectedVassalList.indexOf(param1),1);
               }
               else
               {
                  this._selectedFriendList.splice(this._selectedFriendList.indexOf(param1),1);
               }
               break;
            case 1:
               if(this.isVassal(param1))
               {
                  this._selectedVassalList.splice(this._selectedVassalList.indexOf(param1),1);
               }
               else
               {
                  this._selectedFriendList.splice(this._selectedFriendList.indexOf(param1),1);
                  this._state = 0;
               }
               break;
            case 2:
               if(this.isVassal(param1))
               {
                  this._selectedVassalList.splice(this._selectedVassalList.indexOf(param1),1);
                  this._state = 0;
               }
               else
               {
                  this._selectedFriendList.splice(this._selectedFriendList.indexOf(param1),1);
               }
               break;
            case 3:
               if(this.isVassal(param1))
               {
                  this._selectedVassalList.splice(this._selectedVassalList.indexOf(param1),1);
                  this._state = 1;
               }
               else
               {
                  this._selectedFriendList.splice(this._selectedFriendList.indexOf(param1),1);
                  this._state = 2;
               }
         }
         if(this._selectedList.indexOf(param1) != -1)
         {
            this._selectedList.splice(this._selectedList.indexOf(param1),1);
            sendNotification(NoticeConst.SELECT_ROBOT_OK);
            return;
         }
         throw new Error("要删除的id尚未存在在以选择列表中");
      }
      
      private function isVassal(param1:int) : Boolean
      {
         var _loc2_:int = int(this._vassalList.length);
         var _loc3_:int = 0;
         while(_loc3_ < _loc2_)
         {
            if(this._vassalList[_loc3_].uid == param1)
            {
               return true;
            }
            _loc3_++;
         }
         return false;
      }
      
      public function get selectedList() : Array
      {
         return this._selectedList.slice();
      }
      
      public function get currentList() : Array
      {
         return this._currentList.slice();
      }
      
      public function get maxPages() : int
      {
         return this._maxPages;
      }
      
      public function getBestFriends(param1:int, param2:int = 10) : void
      {
         this.socket.regCallback(NetConst.RE_FRIEND_GETBESTFRIEND,this.onGetBestFriends);
         this.socket.sendMessage(NetConst.CS_FRIEND_GETBESTFRIEND,new SocketCallback(NetConst.RE_FRIEND_GETBESTFRIEND,[param1]),param1,param2);
      }
      
      private function onGetBestFriends(param1:SocketDataEvent) : void
      {
         var _loc5_:* = undefined;
         this.socket.removeCallback(NetConst.RE_FRIEND_GETBESTFRIEND,this.onGetBestFriends);
         var _loc2_:* = param1.data;
         var _loc3_:* = _loc2_.userinfo;
         this._maxPages = _loc2_.pagenum;
         var _loc4_:Array = [];
         for(_loc5_ in _loc3_)
         {
            _loc4_.push(_loc3_[_loc5_]);
            this._robotMap[_loc5_] = _loc3_[_loc5_];
         }
         this._currentList = _loc4_;
         this._currentSelectList = this._selectedFriendList;
         this._type = this.TYPE_FRIEND;
         sendNotification(NoticeConst.SC_TEAM_ROBOT_GETDATA,{
            "currentPage":param1.callbackParames[0],
            "maxPage":this._maxPages
         });
      }
      
      public function getVassals() : void
      {
         this.socket.regCallback(NetConst.RE_VASSAL_GETVASSALUSERINFO,this.onGetVassal);
         this.socket.sendMessage(NetConst.CS_VASSAL_GETVASSALUSERINFO,new SocketCallback(NetConst.RE_VASSAL_GETVASSALUSERINFO));
      }
      
      private function onGetVassal(param1:SocketDataEvent) : void
      {
         var _loc4_:* = undefined;
         this.socket.removeCallback(NetConst.RE_VASSAL_GETVASSALUSERINFO,this.onGetVassal);
         this._maxPages = 1;
         var _loc2_:Array = [];
         var _loc3_:* = param1.data;
         for(_loc4_ in _loc3_)
         {
            _loc2_.push(_loc3_[_loc4_]);
            this._robotMap[_loc4_] = _loc3_[_loc4_];
         }
         this._vassalList = _loc2_;
         this._currentList = this._vassalList;
         this._currentSelectList = this._selectedVassalList;
         this._type = this.TYPE_VASSAL;
         this.initState();
         sendNotification(NoticeConst.SC_TEAM_ROBOT_GETDATA,{
            "currentPage":1,
            "maxPage":1
         });
      }
      
      private function initState() : void
      {
         var _loc3_:int = 0;
         var _loc1_:int = int(this._selectedList.length);
         var _loc2_:int = 0;
         while(_loc2_ < _loc1_)
         {
            _loc3_ = int(this._selectedList[_loc2_]);
            if(this.isVassal(_loc3_))
            {
               if(this._selectedVassalList.indexOf(_loc3_) == -1)
               {
                  this._selectedVassalList.push(_loc3_);
               }
            }
            else if(this._selectedFriendList.indexOf(_loc3_) == -1)
            {
               this._selectedFriendList.push(_loc3_);
            }
            _loc2_++;
         }
         this._state = int(this._selectedVassalList.length >= this.MAX_VASSALS) << 1 | int(this._selectedFriendList.length >= this.MAX_FRIENDS);
      }
      
      private function get socket() : BabelTimeSocket
      {
         return BabelTimeSocket.getInstance();
      }
      
      public function setSetting(param1:Object) : void
      {
         var _loc2_:* = undefined;
         this._settingList = [];
         for(_loc2_ in param1)
         {
            this._settingList.push(_loc2_);
            this._robotMap[_loc2_] = param1[_loc2_];
         }
         this._selectedList = this._settingList.slice();
      }
      
      public function saveSetting() : void
      {
         var _loc1_:TeamProxy = facade.retrieveProxy(TeamProxy.NAME) as TeamProxy;
         if(this._selectedList.length == 0)
         {
            sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":Globalization.getString("copy.84"),
               "textFormat":TextFormatLib.red_12px
            });
         }
         if(arrayEqual(this._settingList,this._selectedList))
         {
            sendNotification(NoticeConst.SC_SAVE_SETTING_END);
         }
         var _loc2_:* = this.adaptSettingObject();
         this.socket.regCallback(NetConst.RE_COPY_SAVEINVITESETTING,this.onSetInvaiteSetting);
         var _loc3_:String = _loc1_.isActivity ? NetConst.CS_COPY_SAVEINVITESETTING : NetConst.CS_COPY_SAVECOMMONGROUPBATTLEINVITESETTING;
         this.socket.sendMessage(_loc3_,new SocketCallback(NetConst.RE_COPY_SAVEINVITESETTING,[_loc2_]),_loc2_);
      }
      
      private function onSetInvaiteSetting(param1:SocketDataEvent) : void
      {
         this.socket.removeCallback(NetConst.RE_COPY_SAVEINVITESETTING,this.onSetInvaiteSetting);
         this._settingList = this._selectedList.slice();
         sendNotification(NoticeConst.POP_TEXT_TIPS,{
            "text":Globalization.getString("copy.85"),
            "textFormat":TextFormatLib.greenbig_12px
         });
         sendNotification(NoticeConst.SC_SAVE_SETTING,param1.callbackParames[0]);
         sendNotification(NoticeConst.SC_SAVE_SETTING_END);
      }
      
      private function adaptSettingObject() : *
      {
         var _loc4_:* = undefined;
         var _loc1_:* = {};
         var _loc2_:int = int(this._selectedList.length);
         var _loc3_:int = 0;
         while(_loc3_ < _loc2_)
         {
            _loc4_ = this._selectedList[_loc3_];
            _loc1_[_loc4_] = this._robotMap[_loc4_];
            _loc3_++;
         }
         return _loc1_;
      }
      
      public function isFrozen() : Boolean
      {
         var _loc4_:* = undefined;
         var _loc1_:int = int(this._selectedVassalList.length);
         var _loc2_:int = 0;
         var _loc3_:Object = {};
         for each(_loc4_ in this._selectedVassalList)
         {
            _loc3_[_loc4_] = _loc4_;
         }
         for each(_loc4_ in this._selectedFriendList)
         {
            if(!_loc3_[_loc4_])
            {
               _loc2_++;
            }
         }
         if(_loc1_ + _loc2_ >= this.maxNum)
         {
            return true;
         }
         switch(this._type)
         {
            case this.TYPE_FRIEND:
               return _loc2_ >= this.MAX_FRIENDS;
            case this.TYPE_VASSAL:
               return _loc1_ >= this.MAX_VASSALS;
            default:
               throw new Error("参数错误");
         }
      }
      
      public function clearRobotMap() : void
      {
         var _loc1_:String = null;
         for each(_loc1_ in this._robotMap)
         {
            delete this._robotMap[_loc1_];
         }
      }
      
      public function reInit(param1:int) : void
      {
         this._maxNum = param1;
         this._state = 0;
         this._robotMap = {};
         this._selectedFriendList = [];
         this._selectedVassalList = [];
         this._maxPages = 0;
         this._vassalList = null;
         this._currentList = null;
         this._selectedList = null;
         this._settingList = null;
         this._currentSelectList = null;
         this._type = null;
      }
   }
}

