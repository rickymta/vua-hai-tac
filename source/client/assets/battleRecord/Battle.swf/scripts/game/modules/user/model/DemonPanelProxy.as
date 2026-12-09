package game.modules.user.model
{
   import game.data.MainData;
   import game.data.group.HeroDetailData;
   import game.data.spirit.SpiritData;
   import game.modules.user.mediator.HeroesInfoMediator;
   import game.mvc.NoticeConst;
   import game.net.BabelTimeSocket;
   import game.net.NetConst;
   import game.net.SocketCallback;
   import game.net.SocketDataEvent;
   import mmo.ext.font.TextFormatLib;
   import org.puremvc.as3.patterns.proxy.Proxy;
   import util.Globalization;
   
   public class DemonPanelProxy extends Proxy
   {
      
      public static const NAME:String = "DemonPanelProxy";
      
      public var id:int;
      
      public function DemonPanelProxy()
      {
         super(NAME);
      }
      
      public function getEquip(param1:Object) : void
      {
         BabelTimeSocket.getInstance().regCallback(NetConst.RE_SPIRIT_EQUIP,this.getInfoHandler);
         BabelTimeSocket.getInstance().sendMessage(NetConst.CS_SPIRIT_EQUIP,new SocketCallback(NetConst.RE_SPIRIT_EQUIP,[param1]),param1[0],param1[1]);
      }
      
      private function getInfoHandler(param1:SocketDataEvent) : void
      {
         var _loc2_:Array = null;
         var _loc3_:SpiritData = null;
         var _loc4_:HeroDetailData = null;
         var _loc5_:HeroDetailData = null;
         BabelTimeSocket.getInstance().removeCallback(NetConst.RE_SPIRIT_EQUIP,this.getInfoHandler);
         if(param1.error == "ok")
         {
            _loc2_ = param1.callbackParames[0];
            _loc3_ = MainData.getInstance().spiritGroupData.getPetDataByPetID(_loc2_[0]);
            if(_loc3_.owner != 0 && _loc3_.owner != 1)
            {
               _loc5_ = MainData.getInstance().groupData.indexHeroByid(_loc3_.owner);
               _loc5_.elveInfo.elveid = 0;
            }
            _loc4_ = MainData.getInstance().groupData.indexHeroByid(_loc2_[1]);
            MainData.getInstance().spiritGroupData.cave_slots = param1.data.cave_slots;
            MainData.getInstance().spiritGroupData.equip_elveid = param1.data.equip_elveid;
            MainData.getInstance().spiritGroupData.forest_slots = param1.data.forest_slots;
            MainData.getInstance().spiritGroupData.gold_feed_date = param1.data.gold_feed_date;
            MainData.getInstance().spiritGroupData.gold_feed_times = param1.data.gold_feed_times;
            MainData.getInstance().spiritGroupData.normal_feed_date = param1.data.normal_feed_date;
            MainData.getInstance().spiritGroupData.normal_feed_times = param1.data.normal_feed_times;
            MainData.getInstance().spiritGroupData.uid = param1.data.uid;
            MainData.getInstance().spiritGroupData.va_elvesinfo = param1.data.va_elvesinfo;
            _loc4_.elveInfo.elveid = _loc2_[0];
            if(_loc4_.isRole)
            {
               MainData.getInstance().spiritGroupData.equip_elveid = _loc2_[0];
               MainData.getInstance().spiritGroupData.curPet = MainData.getInstance().spiritGroupData.getPetDataByPetID(_loc2_[0].toString());
            }
            sendNotification(NoticeConst.SC_SPIRIT_EQUIP);
            sendNotification(HeroesInfoMediator.REFRESH_HERO_PREPERTY);
            sendNotification(NoticeConst.SC_EQUIPPET_CHANGEFIGHT);
            sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":Globalization.getString("expeditionWorld.139"),
               "textFormat":TextFormatLib.greenBig_14px
            });
         }
      }
   }
}

