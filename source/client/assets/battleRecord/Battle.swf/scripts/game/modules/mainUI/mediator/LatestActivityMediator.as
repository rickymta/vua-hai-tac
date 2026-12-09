package game.modules.mainUI.mediator
{
   import game.core.scene.GameScene;
   import game.data.MainData;
   import game.data.PirateMediator;
   import game.data.openSwitch.OpenSwitchEnum;
   import game.modules.activity.command.ActivityCommand;
   import game.modules.activity.proxy.ActivityProxy;
   import game.modules.mainUI.view.LatestActivityModule;
   import game.mvc.NoticeConst;
   import game.net.BabelTimeSocket;
   import game.net.NetConst;
   import game.net.SocketCallback;
   import game.net.SocketDataEvent;
   import mmo.ext.font.TextFormatLib;
   import org.puremvc.as3.interfaces.INotification;
   import util.Globalization;
   
   public class LatestActivityMediator extends PirateMediator
   {
      
      public static const NAME:String = "game.modules.mainUI.mediator.LatestActivityMediator";
      
      private var _latestActivity:LatestActivityModule;
      
      public function LatestActivityMediator(param1:Object = null)
      {
         super(NAME,param1);
         this._latestActivity = param1 as LatestActivityModule;
         this._latestActivity.showHandler = this.showHandler;
      }
      
      private function showHandler(param1:Object) : void
      {
         checkDataAvialable(this.onComplete);
      }
      
      private function onComplete() : void
      {
         if(!facade.hasProxy(ActivityProxy.NAME))
         {
            return;
         }
         if(MainData.getInstance().openSwitchData.isAlreadyOpen(OpenSwitchEnum.step21))
         {
            this._latestActivity.showLatestActivity();
         }
      }
      
      override protected function dataSource() : Array
      {
         return [MainData.getInstance().openSwitchData];
      }
      
      override public function onRegister() : void
      {
         facade.registerCommand(LatestActivityModule.JOIN_BOAT_BATTLE,ActivityCommand);
         facade.registerCommand(NoticeConst.CS_ACTIVITY_PIRATE_ARENA_LOGIN,ActivityCommand);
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
            sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":Globalization.getString("activity.35"),
               "textFormat":TextFormatLib.format_0xFF0000_14px
            });
         }
         else
         {
            sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":Globalization.getString("activity.36"),
               "textFormat":TextFormatLib.format_0xFF0000_14px
            });
         }
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         var _loc2_:int = 0;
         var _loc3_:Object = null;
         var _loc4_:Array = null;
         switch(param1.getName())
         {
            case NoticeConst.OPEN_NEWSTEP:
               _loc2_ = int(param1.getBody());
               if(_loc2_ == OpenSwitchEnum.step21)
               {
                  this._latestActivity.showLatestActivity();
               }
               break;
            case NoticeConst.SC_GET_BOSS_OFFSET:
               if(MainData.getInstance().openSwitchData.isAlreadyOpen(OpenSwitchEnum.step21))
               {
                  this._latestActivity.showLatestActivity();
               }
               break;
            case NoticeConst.SC_BOSS_CANTERCHECK:
               if(MainData.getInstance().openSwitchData.isAlreadyOpen(OpenSwitchEnum.step21))
               {
                  _loc4_ = param1.getBody() as Array;
                  this._latestActivity.showBossActivity(_loc4_[0],int(_loc4_[1]));
               }
               break;
            case NoticeConst.SC_BOSS_KILL:
               if(MainData.getInstance().openSwitchData.isAlreadyOpen(OpenSwitchEnum.step21))
               {
                  this._latestActivity.showBossActivity(false,15);
                  this._latestActivity.showBossActivity(false,16);
               }
               break;
            case NoticeConst.STAGE_RESIZE:
               this._latestActivity.stageResizeHandler();
               break;
            case LatestActivityModule.ENTER_PIRATE_BATTLE:
               BabelTimeSocket.getInstance().sendMessage(NetConst.CS_GROUP_WAR_ENTER,new SocketCallback(NetConst.RE_GROUP_WAR_ENTER));
               BabelTimeSocket.getInstance().regCallback(NetConst.RE_GROUP_WAR_ENTER,this.getBattleInfoBack);
               break;
            case NoticeConst.SC_GET_BOSS_BOT:
               _loc3_ = param1.getBody();
               if(_loc3_.bot)
               {
                  sendNotification(NoticeConst.POP_TEXT_TIPS,{
                     "text":Globalization.jinruError,
                     "textFormat":TextFormatLib.format_0xFF0000_14px,
                     "runTime":2
                  });
               }
               else
               {
                  sendNotification(NoticeConst.ENTER_WORLDBOSS,_loc3_.bossId);
               }
               break;
            case NoticeConst.SET_GUILD_DEFEND_TIME:
               this._latestActivity.showLatestActivity();
         }
      }
      
      override public function listNotificationInterests() : Array
      {
         return [NoticeConst.STAGE_RESIZE,NoticeConst.OPEN_NEWSTEP,NoticeConst.SC_BOSS_CANTERCHECK,NoticeConst.SC_BOSS_KILL,LatestActivityModule.ENTER_PIRATE_BATTLE,NoticeConst.SC_GET_BOSS_BOT,NoticeConst.SC_GET_BOSS_OFFSET,NoticeConst.SET_GUILD_DEFEND_TIME];
      }
   }
}

