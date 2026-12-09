package partner.mvc.proxy
{
   import game.mvc.NoticeConst;
   import game.net.BabelTimeSocket;
   import game.net.NetConst;
   import game.net.SocketCallback;
   import game.net.SocketDataEvent;
   import mmo.ext.font.TextFormatLib;
   import org.puremvc.as3.patterns.proxy.Proxy;
   import util.Globalization;
   
   public class HeroListProxy extends Proxy
   {
      
      public static const NAME:String = "partner.mvc.proxy.HeroListProxy";
      
      public function HeroListProxy(param1:Object = null)
      {
         super(NAME,param1);
      }
      
      public function trainingHero(param1:int, param2:int, param3:int) : void
      {
         BabelTimeSocket.getInstance().regCallback(NetConst.RE_TRAIN_TRAIN,this.trainingPet_Handler);
         BabelTimeSocket.getInstance().sendMessage(NetConst.CS_TRAIN_TRAIN,new SocketCallback(NetConst.RE_TRAIN_TRAIN,[param1,param2,param3]),param1,param2,param3);
      }
      
      private function trainingPet_Handler(param1:SocketDataEvent) : void
      {
         var _loc2_:int = 0;
         var _loc3_:int = 0;
         var _loc4_:int = 0;
         var _loc5_:TrainingHeroDataProxy = null;
         BabelTimeSocket.getInstance().removeCallback(NetConst.RE_TRAIN_TRAIN,this.trainingPet_Handler);
         if(param1.data != "err")
         {
            _loc2_ = int(param1.callbackParames[0]);
            _loc3_ = int(param1.callbackParames[1]);
            _loc4_ = int(param1.callbackParames[2]);
            _loc5_ = TrainingHeroDataProxy(facade.retrieveProxy(TrainingHeroDataProxy.NAME));
            if(_loc5_.heroInTrainList(_loc2_))
            {
               _loc5_.updateHeroTrainMode(_loc2_,_loc3_,_loc4_,int(param1.data));
               sendNotification(NoticeConst.SC_HERO_CHANGE_TRAINMODE,_loc2_);
            }
            else
            {
               _loc5_.addTrainHero(_loc2_,_loc3_,_loc4_,int(param1.data));
               sendNotification(NoticeConst.POP_TEXT_TIPS,{
                  "text":Globalization.getString("sail.43"),
                  "textFormat":TextFormatLib.format_0x00FF00_12px
               });
               sendNotification(NoticeConst.SC_HERO_TRAININGLIST_CHANGE);
            }
         }
      }
   }
}

