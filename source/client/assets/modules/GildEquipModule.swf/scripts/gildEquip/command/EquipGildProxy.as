package gildEquip.command
{
   import game.data.MainData;
   import game.items.framework.items.ItemFactory;
   import game.mvc.NoticeConst;
   import game.net.BabelTimeSocket;
   import game.net.NetConst;
   import game.net.SocketCallback;
   import game.net.SocketDataEvent;
   import mmo.ext.font.TextFormatLib;
   import org.puremvc.as3.patterns.proxy.Proxy;
   import util.Globalization;
   
   public class EquipGildProxy extends Proxy
   {
      
      public static const NAME:String = "gildEquip.command.EquipGildProxy";
      
      public function EquipGildProxy(param1:Object = null)
      {
         super(NAME,param1);
      }
      
      public function gildEquip(param1:int) : void
      {
         BabelTimeSocket.getInstance().regCallback(NetConst.CS_FORGE_GILDEQUIP,this.gildEquipHandler);
         BabelTimeSocket.getInstance().sendMessage(NetConst.CS_FORGE_GILDEQUIP,new SocketCallback(NetConst.CS_FORGE_GILDEQUIP,[param1]),param1);
      }
      
      private function gildEquipHandler(param1:SocketDataEvent) : void
      {
         var _loc2_:String = null;
         BabelTimeSocket.getInstance().removeCallback(NetConst.CS_FORGE_GILDEQUIP,this.gildEquipHandler);
         if(param1.data.gild_success)
         {
            sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":Globalization.getString("gild.7"),
               "textFormat":TextFormatLib.format_0x00FF00_14px
            });
            for(_loc2_ in param1.data.baginfo)
            {
               MainData.getInstance().bagData.setGridItem(int(_loc2_),ItemFactory.creatItem(param1.data.baginfo[_loc2_]));
            }
            sendNotification(NoticeConst.SC_EQUIPGILD);
         }
      }
   }
}

