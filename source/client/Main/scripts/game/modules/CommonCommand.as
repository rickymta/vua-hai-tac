package game.modules
{
   import flash.external.ExternalInterface;
   import flash.net.URLRequest;
   import flash.net.navigateToURL;
   import game.Environment;
   import game.data.MainData;
   import game.mvc.NoticeConst;
   import mmo.Config;
   import mmo.ext.font.TextFormatLib;
   import org.puremvc.as3.interfaces.INotification;
   import org.puremvc.as3.patterns.command.SimpleCommand;
   import util.Globalization;
   
   public class CommonCommand extends SimpleCommand
   {
      
      public function CommonCommand()
      {
         super();
      }
      
      override public function execute(param1:INotification) : void
      {
         var _loc2_:CommonProxy = facade.retrieveProxy(CommonProxy.NAME) as CommonProxy;
         var _loc3_:Object = param1.getBody();
         switch(param1.getName())
         {
            case NoticeConst.CHARGEGOLD_QUEST:
               this.chargeGoldHandler();
               break;
            case NoticeConst.SC_SET_TITEL:
               MainData.getInstance().titeList.setTitle(int(param1.getBody()),MainData.getInstance().userData.title);
               sendNotification(NoticeConst.SC_TITLEINFO_FRESH);
               break;
            case NoticeConst.SC_DELETE_TITLE:
               MainData.getInstance().titeList.deleteTitle(int(param1.getBody()));
               sendNotification(NoticeConst.SC_TITLEINFO_FRESH);
               break;
            case NoticeConst.SAVE_USER_CONFIG:
               _loc2_.saveUserConfig(_loc3_.key,_loc3_.value,_loc3_.flag,_loc3_.isSave);
               break;
            case NoticeConst.GET_EXIT_TIPS_DATA:
               _loc2_.getTipsInfo();
               break;
            case NoticeConst.CS_GUILDSERVICEWAR_GETGUILDWARINFO:
               _loc2_.getGuildFightResults(int(_loc3_));
               break;
            case NoticeConst.CS_GETDRESS_VALUE_ENTERGAME:
               _loc2_.updataFashionRoom();
               break;
            case NoticeConst.CS_UPDATA_PETROOM_INFO:
               _loc2_.updataPetRoom();
               break;
            case NoticeConst.CS_IS_SHOW_SECRECHARGE:
               _loc2_.isGetPay();
         }
      }
      
      private function chargeGoldHandler() : void
      {
         var _loc1_:String = Environment.loadingParams.js_fun;
         if(_loc1_ != "" && _loc1_ != null)
         {
            ExternalInterface.available && ExternalInterface.call(_loc1_);
            return;
         }
         var _loc2_:String = Environment.loadingParams.pay_url;
         if(_loc2_ != "" && _loc2_ != null)
         {
            navigateToURL(new URLRequest(_loc2_));
         }
         else if(Config.battelDebug)
         {
            sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":Globalization.getString("recharge.7"),
               "textFormat":TextFormatLib.format_0xFF0000_14px
            });
         }
      }
   }
}

