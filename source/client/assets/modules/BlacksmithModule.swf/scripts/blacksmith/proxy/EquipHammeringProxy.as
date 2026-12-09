package blacksmith.proxy
{
   import blacksmith.xmlParser.EquipUpgradeManager;
   import game.data.MainData;
   import game.items.framework.items.ItemFactory;
   import game.manager.XmlManager;
   import game.modules.chat.msgInfo.MessageReceive;
   import game.mvc.NoticeConst;
   import game.net.BabelTimeSocket;
   import game.net.NetConst;
   import game.net.SocketCallback;
   import game.net.SocketDataEvent;
   import mmo.ext.font.TextFormatLib;
   import mx.utils.StringUtil;
   import org.puremvc.as3.patterns.proxy.Proxy;
   import util.Globalization;
   
   public class EquipHammeringProxy extends Proxy
   {
      
      public static const NAME:String = "blacksmith.proxy.EquipHarmmingProxy";
      
      public function EquipHammeringProxy(param1:Object = null)
      {
         super(NAME,param1);
      }
      
      public function forgeEquip(param1:int, param2:int, param3:*) : void
      {
         BabelTimeSocket.getInstance().regCallback(NetConst.RE_FORGE_HAMMERING,this.hammeringHandler);
         BabelTimeSocket.getInstance().sendMessage(NetConst.CS_FORGE_HAMMERING,new SocketCallback(NetConst.RE_FORGE_HAMMERING,[param1,param2,param3]),param1,param2);
      }
      
      private function hammeringHandler(param1:SocketDataEvent) : void
      {
         var _loc2_:String = null;
         var _loc3_:int = 0;
         BabelTimeSocket.getInstance().removeCallback(NetConst.RE_FORGE_HAMMERING,this.hammeringHandler);
         if(param1.data.exchange_success)
         {
            for(_loc2_ in param1.data.bag_modify)
            {
               MainData.getInstance().bagData.setGridItem(int(_loc2_),ItemFactory.creatItem(param1.data.bag_modify[_loc2_]));
            }
            _loc3_ = int(param1.callbackParames[1]);
            MainData.getInstance().userData.belly_num = MainData.getInstance().userData.belly_num - EquipUpgradeManager.instance.getUpNeedBelly(param1.callbackParames[0]);
            MainData.getInstance().userData._purpleSoul = MainData.getInstance().userData._purpleSoul - EquipUpgradeManager.instance.getUpNeedSoul(param1.callbackParames[0]);
            MainData.getInstance().userData.experience_num = MainData.getInstance().userData.experience_num - EquipUpgradeManager.instance.getUpNeedExperience(param1.callbackParames[0]);
            sendNotification(NoticeConst.SC_HAMMERING_EQUIP,[param1.callbackParames[0],param1.callbackParames[2]]);
         }
         else
         {
            sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":Globalization.getString("equipUpgrade.3"),
               "textFormat":TextFormatLib.format_0xFF0000_14px
            });
         }
      }
      
      public function exchangeMaterial(param1:int, param2:int) : void
      {
         BabelTimeSocket.getInstance().regCallback(NetConst.RE_EXCHANGE_EXCHANGEDIRECTITEM,this.exchangeMaterialHandler);
         BabelTimeSocket.getInstance().sendMessage(NetConst.CS_EXCHANGE_EXCHANGEDIRECTITEM,new SocketCallback(NetConst.RE_EXCHANGE_EXCHANGEDIRECTITEM,[param1,param2]),param1,param2);
      }
      
      private function exchangeMaterialHandler(param1:SocketDataEvent) : void
      {
         var key:String = null;
         var xmlL:XML = null;
         var tips:String = null;
         var e:SocketDataEvent = param1;
         BabelTimeSocket.getInstance().removeCallback(NetConst.RE_EXCHANGE_EXCHANGEDIRECTITEM,this.exchangeMaterialHandler);
         if(e.data.exchange_success)
         {
            for(key in e.data.bag_modify)
            {
               MainData.getInstance().bagData.setGridItem(int(key),ItemFactory.creatItem(e.data.bag_modify[key]));
            }
            xmlL = XmlManager.getXml("material_exchange").children().(@id == e.callbackParames[0])[0];
            tips = StringUtil.substitute(Globalization.getString("equipUpgrade.20"),MessageReceive.getItemColorName(xmlL.@aimItem),int(e.callbackParames[1]) * int(xmlL.@num));
            sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":tips,
               "textFormat":TextFormatLib.format_0x00FF00_14px
            });
         }
      }
   }
}

