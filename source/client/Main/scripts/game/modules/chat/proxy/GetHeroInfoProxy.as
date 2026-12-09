package game.modules.chat.proxy
{
   import game.data.group.HeroDetailDataForWatch;
   import game.mvc.NoticeConst;
   import game.mvc.module.ModuleName;
   import game.mvc.module.ModuleParams;
   import game.net.BabelTimeSocket;
   import game.net.NetConst;
   import game.net.SocketCallback;
   import game.net.SocketDataEvent;
   import org.puremvc.as3.patterns.proxy.Proxy;
   
   public class GetHeroInfoProxy extends Proxy
   {
      
      public static const NAME:String = "game.modules.chat.proxy.GetHeroInfoProxy";
      
      public function GetHeroInfoProxy()
      {
         super(NAME,data);
      }
      
      public function getHeroInfo(param1:int, param2:int) : void
      {
         BabelTimeSocket.getInstance().regCallback(NetConst.RE_HERO_GETHEROBYHID,this.getHeroInfoHandler);
         BabelTimeSocket.getInstance().sendMessage(NetConst.CS_HERO_GETHEROBYHID,new SocketCallback(NetConst.RE_HERO_GETHEROBYHID),param1,param2);
      }
      
      private function getHeroInfoHandler(param1:SocketDataEvent) : void
      {
         var _loc2_:ModuleParams = null;
         var _loc3_:HeroDetailDataForWatch = null;
         BabelTimeSocket.getInstance().removeCallback("",this.getHeroInfoHandler);
         if(param1.data != "err")
         {
            _loc2_ = new ModuleParams(ModuleName.module_heroInfoModule,ModuleParams.act_Open);
            _loc2_.isCenter = true;
            _loc2_.isModel = false;
            param1.data.armingInfo = new Object();
            _loc3_ = new HeroDetailDataForWatch(param1.data);
            _loc3_.giftProperty.setGiftProperty(param1.data.all_talnet_arrt,param1.data.cur_formation,param1.data.cur_formation_lv);
            param1.data.name && (_loc3_.name = param1.data.name);
            _loc2_.data = _loc3_;
            sendNotification(NoticeConst.HANDLE_MODULE,_loc2_);
         }
      }
   }
}

