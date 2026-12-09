package game.modules.hero
{
   import game.data.MainData;
   import game.items.framework.items.ItemFactory;
   import game.mvc.NoticeConst;
   import game.net.BabelTimeSocket;
   import game.net.NetConst;
   import game.net.SocketCallback;
   import game.net.SocketDataEvent;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.control.PopUpCenter;
   import mmo.ui.control.window.ConfirmShowItemWindow;
   import mmo.ui.control.window.PopUpWindow;
   import mmo.utils.Guid;
   import mx.utils.StringUtil;
   import org.puremvc.as3.patterns.proxy.Proxy;
   import util.Globalization;
   
   public class HeroInfoProxy extends Proxy
   {
      
      public static const NAME:String = "partner.mvc.proxy.HeroInfoProxy";
      
      public function HeroInfoProxy(param1:Object = null)
      {
         super(NAME,param1);
      }
      
      public function heroRebirth(param1:int) : void
      {
         var confirmRebirth:Function = null;
         var str:String = null;
         var hid:int = param1;
         confirmRebirth = function():void
         {
            var _loc1_:int = MainData.getInstance().groupData.getHeroDataByHeroID(hid).htid;
            BabelTimeSocket.getInstance().regCallback(NetConst.RE_HERO_REBIRTH,heroRebirth_Handler);
            BabelTimeSocket.getInstance().sendMessage(NetConst.CS_HERO_REBIRTH,new SocketCallback(NetConst.RE_HERO_REBIRTH,[hid]),_loc1_);
         };
         var proxy:HeroDataProxy = HeroDataProxy(facade.retrieveProxy(HeroDataProxy.NAME));
         var exp:int = proxy.getRebirthLeftExp(hid);
         if(exp == 0)
         {
            this.confirmWin(StringUtil.substitute(Globalization.getString("trainHero.58"),proxy.getHeroDataByID(hid).name),proxy.getReBirthItems(hid),confirmRebirth);
         }
         else
         {
            if(exp <= 0)
            {
               sendNotification(NoticeConst.POP_TEXT_TIPS,{
                  "text":Globalization.getString("trainHero.60"),
                  "textFormat":TextFormatLib.format_0xFF0000_12px
               });
               return;
            }
            str = Globalization.getString("trainHero.59");
            this.confirmWin(StringUtil.substitute(str,proxy.getRebirthLeftExp(hid),proxy.getHeroDataByID(hid).name),proxy.getReBirthItems(hid),confirmRebirth);
         }
      }
      
      private function heroRebirth_Handler(param1:SocketDataEvent) : void
      {
         var _loc2_:int = 0;
         var _loc3_:HeroDataProxy = null;
         var _loc4_:* = undefined;
         BabelTimeSocket.getInstance().removeCallback(NetConst.RE_HERO_REBIRTH,this.heroRebirth_Handler);
         if(param1.data.ret == "ok")
         {
            _loc2_ = int(param1.callbackParames[0]);
            _loc3_ = facade.retrieveProxy(HeroDataProxy.NAME) as HeroDataProxy;
            for(_loc4_ in param1.data.grid)
            {
               MainData.getInstance().bagData.setGridItem(_loc4_,ItemFactory.creatItem(param1.data.grid[_loc4_]));
            }
            _loc3_.rebirthHero(_loc2_);
         }
      }
      
      private function confirmWin(param1:String, param2:Array, param3:Function) : PopUpWindow
      {
         var _loc4_:ConfirmShowItemWindow = new ConfirmShowItemWindow(param1,param2,param3);
         PopUpCenter.addPopUp(Guid.getUID(),_loc4_,true,true);
         return _loc4_;
      }
   }
}

