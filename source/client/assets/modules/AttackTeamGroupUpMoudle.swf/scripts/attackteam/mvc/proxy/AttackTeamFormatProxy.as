package attackteam.mvc.proxy
{
   import game.mvc.NoticeConst;
   import game.net.BabelTimeSocket;
   import game.net.NetConst;
   import game.net.SocketCallback;
   import game.net.SocketDataEvent;
   import mmo.ext.font.TextFormatLib;
   import org.puremvc.as3.patterns.proxy.Proxy;
   import util.Globalization;
   
   public class AttackTeamFormatProxy extends Proxy
   {
      
      public static const NAME:String = "AttackTeamFormatProxy";
      
      public function AttackTeamFormatProxy()
      {
         super(NAME);
      }
      
      public function getInfo() : void
      {
         BabelTimeSocket.getInstance().regCallback(NetConst.RE_BOATBATTLE_FORMATIONINFO,this.getReturnInfo);
         BabelTimeSocket.getInstance().sendMessage(NetConst.CS_BOATBATTLE_FORMATIONINFO,new SocketCallback(NetConst.RE_BOATBATTLE_FORMATIONINFO));
      }
      
      public function getReturnInfo(param1:SocketDataEvent) : void
      {
         BabelTimeSocket.getInstance().removeCallback(NetConst.RE_BOATBATTLE_FORMATIONINFO,this.getReturnInfo);
         sendNotification(NoticeConst.SC_ATTACKTEAMFORMATINFO,param1.data);
      }
      
      public function saveFormatTeam(param1:Object) : void
      {
         if(param1[1] == 1)
         {
            BabelTimeSocket.getInstance().regCallback(NetConst.RE_BOATBATTLE_SAVEFORMATION,this.getReturnFormatInfo);
            BabelTimeSocket.getInstance().sendMessage(NetConst.CS_BOATBATTLE_SAVEFORMATION,new SocketCallback(NetConst.RE_BOATBATTLE_SAVEFORMATION),param1[0]);
         }
         else
         {
            BabelTimeSocket.getInstance().regCallback(NetConst.RE_BOATBATTLE_CHANGEFORMATION,this.getReturnFormatInfo);
            BabelTimeSocket.getInstance().sendMessage(NetConst.CS_BOATBATTLE_CHANGEFORMATION,new SocketCallback(NetConst.RE_BOATBATTLE_CHANGEFORMATION),param1[0]);
         }
      }
      
      public function getReturnFormatInfo(param1:SocketDataEvent) : void
      {
         BabelTimeSocket.getInstance().removeCallback(NetConst.RE_BOATBATTLE_SAVEFORMATION,this.getReturnFormatInfo);
         if(param1.error == "ok")
         {
            sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":Globalization.getString("AttackTeamGroupUpMoudle.14"),
               "textFormat":TextFormatLib.format_0x00FF00_12px
            });
            return;
         }
         sendNotification(NoticeConst.POP_TEXT_TIPS,{
            "text":Globalization.getString("AttackTeamGroupUpMoudle.15"),
            "textFormat":TextFormatLib.format_0x00FF00_12px
         });
      }
   }
}

