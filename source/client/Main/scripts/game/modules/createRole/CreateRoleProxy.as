package game.modules.createRole
{
   import flash.events.Event;
   import flash.events.TimerEvent;
   import flash.utils.Timer;
   import game.data.BindableData;
   import game.data.MainData;
   import game.manager.GlobalDataManager;
   import game.modules.createRole.data.RoleData;
   import game.modules.statistics.Statistics;
   import game.mvc.NoticeConst;
   import game.mvc.module.ModuleManager;
   import game.mvc.module.ModuleName;
   import game.mvc.module.ModuleParams;
   import game.net.BabelTimeSocket;
   import game.net.NetConst;
   import game.net.SocketCallback;
   import game.net.SocketDataEvent;
   import mmo.ui.control.PopUpCenter;
   import mx.utils.StringUtil;
   import org.puremvc.as3.patterns.proxy.Proxy;
   import util.Globalization;
   
   public class CreateRoleProxy extends Proxy
   {
      
      public static const NAME:String = "game.modules.createRole.CreateRoleProxy";
      
      private var _uid:int;
      
      private var timer:Timer = new Timer(1500,1);
      
      private var loadFlag:Boolean;
      
      private var createFlag:Boolean;
      
      private var _loginTime:int = 3;
      
      public function CreateRoleProxy()
      {
         super(NAME);
      }
      
      public function login(param1:Object) : void
      {
         var data:Object = param1;
         BabelTimeSocket.getInstance().useEncrypt = true;
         BabelTimeSocket.getInstance().regCallback(NetConst.RE_USER_LOGIN,function(param1:SocketDataEvent):void
         {
            BabelTimeSocket.getInstance().removeCallback(NetConst.RE_USER_LOGIN,arguments.callee);
            if(param1.data == "ok")
            {
               sendNotification(NoticeConst.CS_ROLESINFO);
            }
            else if(param1.data == "full")
            {
               PopUpCenter.alertWin(Globalization.getString("createRole.10"));
            }
            else if(param1.data == "timeout")
            {
               PopUpCenter.alertWin(Globalization.getString("createRole.11"));
            }
         });
         BabelTimeSocket.getInstance().sendMessage(NetConst.CS_USER_LOGIN,new SocketCallback(NetConst.RE_USER_LOGIN),data);
      }
      
      public function getUser() : void
      {
         BabelTimeSocket.getInstance().regCallback(NetConst.RE_USER_GET_USERS,function(param1:SocketDataEvent):void
         {
            var _loc3_:RoleData = null;
            BabelTimeSocket.getInstance().removeCallback(NetConst.RE_USER_GET_USERS,arguments.callee);
            if(param1.error == "ok")
            {
               if(param1.data.length)
               {
                  loadMoreAsset();
                  _loc3_ = new RoleData(param1.data[0]);
                  sendNotification(NoticeConst.CS_USERLOGIN,_loc3_);
               }
               else
               {
                  loadCreateAssests();
               }
            }
            else
            {
               PopUpCenter.alertWin(param1.error);
            }
         });
         BabelTimeSocket.getInstance().sendMessage(NetConst.CS_USER_GET_USERS,new SocketCallback(NetConst.RE_USER_GET_USERS));
      }
      
      private function loadMoreAsset() : void
      {
         var _loc3_:String = null;
         var _loc1_:Array = this.getInitModules();
         var _loc2_:Array = [];
         for each(_loc3_ in _loc1_)
         {
            _loc2_ = _loc2_.concat(ModuleManager.instance.getModuleLoadUrls(_loc3_));
         }
         _loc2_.push("ui/UIGuide.swf");
         _loc2_.push("ui/UIMore.swf");
         _loc2_.push("swfs/mc/MC_MainTitleInfo.swf");
         _loc2_.push("swfs/userBox/BattleValue.swf");
         sendNotification(NoticeConst.RE_LOADING,[_loc2_,this.loadComplete]);
      }
      
      private function loadCreateAssests() : void
      {
         var _loc1_:Array = this.getInitModules();
         var _loc2_:Array = ["uiHD/uiHD.swf","modules/CreateRoleModule.swf"];
         sendNotification(NoticeConst.RE_LOADING,[_loc2_,this.loadCreateAssestsComplete]);
      }
      
      private function loadCreateAssestsComplete() : void
      {
         sendNotification(NoticeConst.VISIBLE_LOADING,false);
         var _loc1_:ModuleParams = new ModuleParams(ModuleName.module_selectRole,ModuleParams.act_Open);
         _loc1_.isCenter = true;
         _loc1_.isModel = false;
         facade.sendNotification(NoticeConst.HANDLE_MODULE,_loc1_);
      }
      
      private function loadComplete() : void
      {
         this.loadFlag = true;
         if(this.createFlag)
         {
            this.enterGame();
         }
      }
      
      private function createComplete() : void
      {
         this.createFlag = true;
         if(this.loadFlag)
         {
            this.enterGame();
         }
      }
      
      private function enterGame() : void
      {
         sendNotification(NoticeConst.REMOVE_LOADING);
         sendNotification(NoticeConst.ENTER_GAME);
         ModuleManager.instance.createModule(ModuleName.module_achievementPresention);
         ModuleManager.instance.createModule(ModuleName.module_heroInfoModule);
         Statistics.GameEvent(Statistics.ENTERGAME);
      }
      
      public function sendData(param1:uint) : void
      {
         this._uid = param1;
         if(this._loginTime > 0)
         {
            --this._loginTime;
            BabelTimeSocket.getInstance().onCloseCallback = this.loginFaileCallback;
         }
         else
         {
            BabelTimeSocket.getInstance().onCloseCallback = null;
         }
         BabelTimeSocket.getInstance().regCallback(NetConst.RE_USER_USERLOGIN,this.userLoginHandler);
         BabelTimeSocket.getInstance().sendMessage(NetConst.CS_USER_USERLOGIN,new SocketCallback(NetConst.RE_USER_USERLOGIN,[param1]),param1);
      }
      
      private function loginFaileCallback(param1:Event) : void
      {
         var _loc2_:Timer = new Timer(1000);
         _loc2_.addEventListener(TimerEvent.TIMER,this.onTimer);
         _loc2_.start();
      }
      
      private function onTimer(param1:TimerEvent) : void
      {
         param1 && param1.target.removeEventListener(TimerEvent.TIMER,this.onTimer);
         BabelTimeSocket.getInstance().reConnect();
         BabelTimeSocket.getInstance().addEventListener(Event.CONNECT,this.onReConnect);
      }
      
      private function onReConnect(param1:Event) : void
      {
         this.sendData(this._uid);
      }
      
      private function userLoginHandler(param1:SocketDataEvent) : void
      {
         var time:Number = NaN;
         var dt:Date = null;
         var e:SocketDataEvent = param1;
         BabelTimeSocket.getInstance().removeCallback(NetConst.RE_USER_USERLOGIN,this.userLoginHandler);
         if(e.data == "ok")
         {
            BabelTimeSocket.getInstance().onCloseCallback = null;
            BabelTimeSocket.getInstance().useEncrypt = false;
            MainData.getInstance().openSwitchData.addEventListener(BindableData.AVAILABLE,function(param1:Event):void
            {
               var e:Event = param1;
               MainData.getInstance().openSwitchData.removeEventListener(BindableData.AVAILABLE,arguments.callee);
               MainData.getInstance().userData.addEventListener(BindableData.AVAILABLE,function(param1:Event):void
               {
                  MainData.getInstance().userData.removeEventListener(BindableData.AVAILABLE,arguments.callee);
                  var _loc3_:Array = MainData.getInstance().userData.imageDress;
                  GlobalDataManager.instance.heroInfo.dress = _loc3_;
                  var _loc4_:Boolean = MainData.getInstance().userData.showRide;
                  var _loc5_:int = MainData.getInstance().userData.rideId;
                  GlobalDataManager.instance.heroInfo.horseId = _loc4_ && _loc5_ > 0 ? _loc5_ : -1;
                  createComplete();
                  sendNotification(NoticeConst.VISIBLE_LOADING,true);
                  facade.sendNotification(NoticeConst.HANDLE_MODULE,new ModuleParams(ModuleName.module_selectRole,ModuleParams.act_Close));
               });
               MainData.getInstance().userData.send();
            });
            MainData.getInstance().openSwitchData.send();
         }
         else if(e.data == "logined")
         {
            this.timer.addEventListener(TimerEvent.TIMER_COMPLETE,this.timer_Handler);
            this.timer.start();
         }
         else if(String(e.data).indexOf("ban") != -1)
         {
            time = Number(String(e.data).split(":")[1]);
            dt = new Date(time * 1000);
            PopUpCenter.alertWin(StringUtil.substitute(Globalization.getString("userLogin.1"),dt.fullYear,dt.month + 1,dt.date,dt.hours,dt.minutes,dt.seconds));
         }
      }
      
      private function timer_Handler(param1:TimerEvent) : void
      {
         this.timer.stop();
         this.timer.removeEventListener(TimerEvent.TIMER_COMPLETE,this.timer_Handler);
         BabelTimeSocket.getInstance().regCallback(NetConst.RE_USER_USERLOGIN,this.userLoginHandler);
         BabelTimeSocket.getInstance().sendMessage(NetConst.CS_USER_USERLOGIN,new SocketCallback(NetConst.RE_USER_USERLOGIN),this._uid);
      }
      
      protected function getInitModules() : Array
      {
         return [ModuleName.module_TownMap,ModuleName.module_achievementPresention,ModuleName.module_UserTenurePanel,ModuleName.module_TopSpecialButtonModule,ModuleName.module_BottomButtonModule,ModuleName.module_UserInfoBox,ModuleName.module_Chat,ModuleName.module_BoardCast];
      }
   }
}

