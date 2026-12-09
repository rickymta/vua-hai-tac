package game.modules.battle.commands
{
   import flash.net.URLRequest;
   import flash.net.navigateToURL;
   import game.Environment;
   import mmo.Config;
   import org.puremvc.as3.interfaces.INotification;
   import org.puremvc.as3.patterns.command.SimpleCommand;
   
   public class PlayBattleInNewPage extends SimpleCommand
   {
      
      public function PlayBattleInNewPage()
      {
         super();
      }
      
      override public function execute(param1:INotification) : void
      {
         var _loc3_:String = null;
         var _loc4_:Object = null;
         var _loc2_:String = param1.getBody() as String;
         if(_loc2_ != "" && _loc2_ != null && Config.serverID != null && Config.serverID != "")
         {
            if(Config.clientDebug)
            {
               _loc3_ = "http://192.168.1.203:10000/game/replay?serverid=" + Config.serverID + "&bid=" + _loc2_;
            }
            else
            {
               _loc4_ = Environment.loadingParams;
               if((Boolean(_loc4_)) && _loc4_.hasOwnProperty("recordUrl"))
               {
                  _loc3_ = _loc4_.recordUrl;
               }
               else
               {
                  _loc3_ = "http://www.zuiyouxi.com/game/replay";
               }
               _loc3_ += "?serverid=" + Config.serverID + "&bid=" + _loc2_;
            }
            navigateToURL(new URLRequest(_loc3_),"_blank");
         }
         else
         {
            trace("PlayBattleInNewPage error");
         }
      }
   }
}

