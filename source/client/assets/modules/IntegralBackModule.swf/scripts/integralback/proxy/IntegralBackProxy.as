package integralback.proxy
{
   import game.data.MainData;
   import game.mvc.NoticeConst;
   import game.net.BabelTimeSocket;
   import game.net.NetConst;
   import game.net.SocketCallback;
   import game.net.SocketDataEvent;
   import mmo.ext.font.TextFormatLib;
   import mx.utils.StringUtil;
   import org.puremvc.as3.patterns.proxy.Proxy;
   import util.Globalization;
   
   public class IntegralBackProxy extends Proxy
   {
      
      public static const NAME:String = "integralback.proxy.IntegralBackProxy";
      
      public function IntegralBackProxy()
      {
         super(NAME);
      }
      
      public function getIntegralInfo() : void
      {
         BabelTimeSocket.getInstance().regCallback(NetConst.RE_INTEGRAL_INFO,this.getIntegralHandler);
         BabelTimeSocket.getInstance().sendMessage(NetConst.CS_INTEGRAL_INFO,new SocketCallback(NetConst.RE_INTEGRAL_INFO));
      }
      
      private function getIntegralHandler(param1:SocketDataEvent) : void
      {
         BabelTimeSocket.getInstance().removeCallback(NetConst.RE_INTEGRAL_INFO,this.getIntegralHandler);
         sendNotification(NoticeConst.SC_INTEGRAL_INFOGET,param1.data);
      }
      
      public function integralBackFun(param1:int, param2:int, param3:int, param4:int, param5:String) : void
      {
         BabelTimeSocket.getInstance().regCallback(NetConst.RE_INTEGRAL_GET_BACK,this.reIntegralBackFun);
         BabelTimeSocket.getInstance().sendMessage(NetConst.CS_INTEGRAL_GET_BACK,new SocketCallback(NetConst.RE_INTEGRAL_GET_BACK,[param1,param3,param4,param5]),param1,param2);
      }
      
      private function reIntegralBackFun(param1:SocketDataEvent) : void
      {
         var _loc6_:int = 0;
         var _loc7_:String = null;
         var _loc2_:int = int((param1.callbackParames as Array)[0]);
         var _loc3_:int = int((param1.callbackParames as Array)[1]);
         var _loc4_:int = int((param1.callbackParames as Array)[2]);
         var _loc5_:String = (param1.callbackParames as Array)[3];
         BabelTimeSocket.getInstance().removeCallback(NetConst.RE_INTEGRAL_GET_BACK,this.reIntegralBackFun);
         if(param1.data != null)
         {
            if(_loc3_ == 1)
            {
               MainData.getInstance().userData.gold_num = MainData.getInstance().userData.gold_num - _loc4_;
            }
            else
            {
               MainData.getInstance().userData.belly_num = MainData.getInstance().userData.belly_num - _loc4_;
            }
            _loc6_ = int(param1.data.recscore);
            _loc7_ = StringUtil.substitute(Globalization.getString("integralBackModule.5"),_loc5_,_loc6_);
            sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":_loc7_,
               "textFormat":TextFormatLib.format_0x00FF00_14px
            });
            sendNotification(NoticeConst.SC_INTEGRAL_GETSCORE_BACK,_loc2_);
         }
      }
   }
}

