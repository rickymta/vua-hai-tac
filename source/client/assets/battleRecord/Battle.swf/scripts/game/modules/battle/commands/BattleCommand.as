package game.modules.battle.commands
{
   import game.core.scene.GameScene;
   import game.modules.battle.BattleConst;
   import game.modules.battle.proxy.BattleRecordPlayProxy;
   import game.mvc.AppFacade;
   import game.mvc.NoticeConst;
   import game.net.BabelTimeSocket;
   import game.net.SocketCallback;
   import mmo.Config;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.control.PopUpCenter;
   import org.puremvc.as3.interfaces.INotification;
   import org.puremvc.as3.patterns.command.SimpleCommand;
   import util.DisplayHelper;
   import util.Globalization;
   
   public class BattleCommand extends SimpleCommand
   {
      
      public function BattleCommand()
      {
         super();
      }
      
      override public function execute(param1:INotification) : void
      {
         var data:Object = null;
         var proxy:BattleRecordPlayProxy = null;
         var loadCast:String = null;
         var str:String = null;
         var notification:INotification = param1;
         switch(notification.getName())
         {
            case NoticeConst.ENTER_BATTLE:
               if(!BattleConst.isBattle)
               {
                  data = notification.getBody();
                  if(data != null)
                  {
                     proxy = facade.retrieveProxy(BattleRecordPlayProxy.NAME) as BattleRecordPlayProxy;
                     proxy.preloadBattleSource(data);
                     BattleConst.isBattle = true;
                  }
                  else
                  {
                     DisplayHelper.removeFromStage(BattleConst.mask);
                     if(Config.clientDebug)
                     {
                        GameScene.enterScene(GameScene.BATTLE,null);
                     }
                     else
                     {
                        sendNotification(NoticeConst.EXIT_BATTLE);
                        sendNotification(NoticeConst.BATTLE_PLAY_END);
                        BattleConst.isBattle = false;
                     }
                  }
               }
               else
               {
                  sendNotification(NoticeConst.POP_TEXT_TIPS,{
                     "text":Globalization.getString("battle.64"),
                     "textFormat":TextFormatLib.greenbig_14px
                  });
               }
               break;
            case NoticeConst.BATTLE_SOURCE_LOADER_ERROR:
               BattleConst.isBattle = false;
               AppFacade.instance.sendNotification(NoticeConst.CONTROL_LOADING_END);
               DisplayHelper.removeFromStage(BattleConst.mask);
               PopUpCenter.alertWin(Globalization.getString("battle.56"),null,function():void
               {
                  AppFacade.instance.sendNotification(NoticeConst.EXIT_BATTLE);
                  AppFacade.instance.sendNotification(NoticeConst.BATTLE_PLAY_END);
               },true);
               break;
            case NoticeConst.BATTLE_ANIMATION_CACHE_END:
               loadCast = notification.getBody() as String;
               str = "";
               str += "name: battleAnimationCacheCost\n";
               str += "message:battle cache animation cost : " + loadCast + "sec \n";
               BabelTimeSocket.getInstance().sendMessage("gm.reportClientError",new SocketCallback(""),str);
         }
      }
   }
}

