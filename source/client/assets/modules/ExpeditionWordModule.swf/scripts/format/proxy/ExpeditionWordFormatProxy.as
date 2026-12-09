package format.proxy
{
   import flash.utils.Dictionary;
   import game.core.scene.GameScene;
   import game.data.MainData;
   import game.data.group.HeroDetailData;
   import game.mvc.NoticeConst;
   import game.net.BabelTimeSocket;
   import game.net.NetConst;
   import game.net.SocketCallback;
   import game.net.SocketDataEvent;
   import org.puremvc.as3.patterns.proxy.Proxy;
   
   public class ExpeditionWordFormatProxy extends Proxy
   {
      
      public static const NAME:String = "ExpeditionWordFormatProxy";
      
      public var heroArr:Object = {};
      
      public var heroDictionary:Dictionary;
      
      public function ExpeditionWordFormatProxy()
      {
         super(NAME);
         this.heroDictionary = new Dictionary();
      }
      
      public function formatInfo(param1:Object) : void
      {
         this.heroArr = this.getHeroArr(param1);
         BabelTimeSocket.getInstance().regCallback(NetConst.RE_BURNINGCRUSADE_READY,this.formatInfoHandler);
         BabelTimeSocket.getInstance().sendMessage(NetConst.CS_BURNINGCRUSADE_READY,new SocketCallback(NetConst.RE_BURNINGCRUSADE_READY),this.heroArr);
      }
      
      public function getHeroArr(param1:Object) : Array
      {
         var _loc2_:Array = [];
         var _loc3_:int = 0;
         while(_loc3_ < param1.length)
         {
            if(param1[_loc3_].hero)
            {
               _loc2_.push(param1[_loc3_].hero.hid);
               this.heroDictionary[param1[_loc3_].hero.hid] = param1[_loc3_].hero;
            }
            _loc3_++;
         }
         return _loc2_;
      }
      
      public function formatInfoHandler(param1:SocketDataEvent) : void
      {
         BabelTimeSocket.getInstance().removeCallback(NetConst.RE_BURNINGCRUSADE_READY,this.formatInfoHandler);
         if(param1.data.success)
         {
            param1.data.formation.push(0,0,0,0);
            sendNotification(NoticeConst.SC_EXPTEDITIONWORDFORMAT,{
               "hids":param1.data.formation,
               "heros":this.heroDictionary
            });
         }
      }
      
      public function changeFormatHeros(param1:Object) : void
      {
         this.heroArr = param1;
         BabelTimeSocket.getInstance().regCallback(NetConst.RE_BURNINGCRUSADE_CHANGEFROMATION,this.changFormatHandler);
         BabelTimeSocket.getInstance().sendMessage(NetConst.CS_BURNINGCRUSADE_CHANGEFROMATION,new SocketCallback(NetConst.RE_BURNINGCRUSADE_CHANGEFROMATION),this.heroArr);
      }
      
      private function changFormatHandler(param1:SocketDataEvent) : void
      {
         BabelTimeSocket.getInstance().removeCallback(NetConst.RE_BURNINGCRUSADE_CHANGEFROMATION,this.changFormatHandler);
         if(param1.data.success)
         {
            sendNotification(NoticeConst.SC_CHANGFORMATHEROS,this.heroArr);
         }
      }
      
      public function getNewInfo(param1:Object) : void
      {
         BabelTimeSocket.getInstance().regCallback(NetConst.RE_BURNINGCRUSADE_CREATENEWGAME,this.getNewInfoHandler);
         BabelTimeSocket.getInstance().sendMessage(NetConst.CS_BURNINGCRUSADE_CREATENEWGAME,new SocketCallback(NetConst.RE_BURNINGCRUSADE_CREATENEWGAME),Boolean(param1));
      }
      
      private function getNewInfoHandler(param1:SocketDataEvent) : void
      {
         BabelTimeSocket.getInstance().removeCallback(NetConst.RE_BURNINGCRUSADE_CREATENEWGAME,this.getNewInfoHandler);
         if(param1.data.success)
         {
            GameScene.enterScene(GameScene.EXPEDITIONWORD,param1.data);
         }
      }
      
      public function getNewFormatInfo() : void
      {
         BabelTimeSocket.getInstance().regCallback(NetConst.RE_BURNINGCRUSADE_GETFROMATION,this.getNewFormatInfoHandler);
         BabelTimeSocket.getInstance().sendMessage(NetConst.CS_BURNINGCRUSADE_GETFROMATION,new SocketCallback(NetConst.RE_BURNINGCRUSADE_GETFROMATION));
      }
      
      private function getNewFormatInfoHandler(param1:SocketDataEvent) : void
      {
         var _loc2_:* = undefined;
         var _loc3_:HeroDetailData = null;
         BabelTimeSocket.getInstance().removeCallback(NetConst.RE_BURNINGCRUSADE_GETFROMATION,this.getNewFormatInfoHandler);
         if(param1.data.success)
         {
            for(_loc2_ in param1.data.myFormation)
            {
               _loc3_ = MainData.getInstance().groupData.getHeroDataByHeroID(param1.data.myFormation[_loc2_]);
               this.heroDictionary[param1.data.myFormation[_loc2_]] = _loc3_;
            }
            sendNotification(NoticeConst.SC_GETWORLDFORMATION,{
               "format":param1.data.myFormation,
               "heros":this.heroDictionary
            });
         }
      }
   }
}

