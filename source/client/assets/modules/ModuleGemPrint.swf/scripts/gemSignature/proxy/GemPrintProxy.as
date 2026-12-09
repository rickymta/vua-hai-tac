package gemSignature.proxy
{
   import game.data.MainData;
   import game.items.ItemManager;
   import game.items.framework.items.Gem;
   import game.modules.chat.msgInfo.MessageReceive;
   import game.mvc.NoticeConst;
   import game.net.BabelTimeSocket;
   import game.net.NetConst;
   import game.net.SocketCallback;
   import game.net.SocketDataEvent;
   import gemSignature.manager.GemPrintManager;
   import mmo.ext.font.TextFormatLib;
   import mx.utils.StringUtil;
   import org.puremvc.as3.patterns.proxy.Proxy;
   import util.Globalization;
   
   public class GemPrintProxy extends Proxy
   {
      
      public static const NAME:String = "gemSignature.proxy.SignatureProxy";
      
      public function GemPrintProxy(param1:Object = null)
      {
         super(NAME,param1);
      }
      
      public function getHeroList() : Array
      {
         return MainData.getInstance().groupData.list;
      }
      
      public function get signStone() : int
      {
         return data.carved_stone;
      }
      
      public function get recoverStone() : int
      {
         return data.reduction_stone;
      }
      
      public function getGemPrintInfo() : void
      {
         BabelTimeSocket.getInstance().regCallback(NetConst.RE_GET_GEM_PRINTINFO,this.getPrintInfoBack);
         BabelTimeSocket.getInstance().sendMessage(NetConst.CS_GET_GEM_PRINTINFO,new SocketCallback(NetConst.RE_GET_GEM_PRINTINFO));
      }
      
      private function getPrintInfoBack(param1:SocketDataEvent) : void
      {
         BabelTimeSocket.getInstance().removeCallback(NetConst.RE_GET_GEM_PRINTINFO,this.getPrintInfoBack);
         if(param1.data != "err")
         {
            setData(param1.data);
            sendNotification(NoticeConst.SC_GET_GEM_PRINTINFO);
         }
      }
      
      public function gemPrint(param1:int) : void
      {
         BabelTimeSocket.getInstance().regCallback(NetConst.RE_GEM_PRINT,this.printGemBack);
         BabelTimeSocket.getInstance().sendMessage(NetConst.CS_GEM_PRINT,new SocketCallback(NetConst.RE_GEM_PRINT,[param1]),param1);
      }
      
      private function printGemBack(param1:SocketDataEvent) : void
      {
         var _loc2_:int = 0;
         var _loc3_:Gem = null;
         var _loc4_:int = 0;
         var _loc5_:String = null;
         var _loc6_:String = null;
         BabelTimeSocket.getInstance().removeCallback(NetConst.RE_GEM_PRINT,this.printGemBack);
         if(param1.data != "err")
         {
            _loc2_ = int(param1.callbackParames[0]);
            _loc3_ = ItemManager.getInstance().getItemInstanceByID(_loc2_) as Gem;
            _loc4_ = GemPrintManager.getPrintCost(_loc3_);
            data.carved_stone -= _loc4_;
            data.carved_stone = data.carved_stone <= 0 ? 0 : data.carved_stone;
            _loc3_.gem_imprint_lv = _loc3_.printLv + 1;
            _loc3_.gem_imprint_attr = param1.data;
            _loc5_ = MessageReceive.getItemColorName(_loc3_.template.id);
            _loc6_ = StringUtil.substitute(Globalization.getString("gemSignature.11"),_loc5_);
            sendNotification(GemPrintManager.PRINT_COMPLETE_TIPS,_loc6_);
            sendNotification(NoticeConst.SC_GEM_PRINT,data.carved_stone);
         }
         else
         {
            sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":Globalization.getString("gemSignature.6"),
               "textFormat":TextFormatLib.format_0xFF0000_14px
            });
         }
      }
   }
}

