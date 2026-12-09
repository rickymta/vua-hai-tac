package attackongeneralsteammodule.mvc.model
{
   import game.data.MainData;
   import game.mvc.NoticeConst;
   import game.net.BabelTimeSocket;
   import game.net.NetConst;
   import game.net.SocketCallback;
   import game.net.SocketDataEvent;
   import org.puremvc.as3.patterns.proxy.Proxy;
   
   public class AttackGetPrizeProxy extends Proxy
   {
      
      public static const NAME:String = "AttackGetPrizeProxy";
      
      private var attackPrizeArr:Array = [];
      
      public function AttackGetPrizeProxy()
      {
         super(NAME);
      }
      
      public function getHero(param1:Object) : void
      {
         BabelTimeSocket.getInstance().regCallback(NetConst.RE_BOATBATTLE_RECRUITHERO,this.infoRenturnHero);
         BabelTimeSocket.getInstance().sendMessage(NetConst.CS_BOATBATTLE_RECRUITHERO,new SocketCallback(NetConst.RE_BOATBATTLE_RECRUITHERO,[int(param1)]),int(param1));
      }
      
      public function infoRenturnHero(param1:SocketDataEvent) : void
      {
         var _loc2_:int = 0;
         BabelTimeSocket.getInstance().removeCallback(NetConst.RE_BOATBATTLE_RECRUITHERO,this.infoRenturnHero);
         if(param1.data == "ok")
         {
            _loc2_ = int(param1.callbackParames[0]);
            MainData.getInstance().tavernData.addHeroID2RecruitList(_loc2_);
            sendNotification(NoticeConst.SC_ATTACKGETHERO,_loc2_);
         }
      }
   }
}

