package game.modules.bag.commond
{
   import game.data.MainData;
   import game.modules.bag.proxy.BagProxy;
   import game.mvc.NoticeConst;
   import mmo.ext.font.TextFormatLib;
   import org.puremvc.as3.interfaces.INotification;
   import org.puremvc.as3.patterns.command.SimpleCommand;
   import util.Globalization;
   
   public class SellItemCommand extends SimpleCommand
   {
      
      public function SellItemCommand()
      {
         super();
      }
      
      override public function execute(param1:INotification) : void
      {
         if(MainData.getInstance().userData.belly_num > 10000000000)
         {
            sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":Globalization.getString("bag.76"),
               "textFormat":TextFormatLib.format_0xFF0000_14px
            });
            return;
         }
         BagProxy(facade.retrieveProxy(BagProxy.NAME)).sellItem(param1.getBody());
      }
   }
}

