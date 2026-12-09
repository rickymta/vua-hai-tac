package gemExplore.proxy
{
   import flash.geom.Point;
   import game.data.MainData;
   import game.mvc.NoticeConst;
   import game.net.BabelTimeSocket;
   import game.net.NetConst;
   import game.net.SocketCallback;
   import game.net.SocketDataEvent;
   import gemExplore.util.ExploreUtil;
   import mmo.ext.font.TextFormatLib;
   import mx.utils.StringUtil;
   import org.puremvc.as3.patterns.proxy.Proxy;
   import util.Globalization;
   
   public class GemIntegralProxy extends Proxy
   {
      
      public static const NAME:String = "gemExplore.proxy.GemIntegralProxy";
      
      public function GemIntegralProxy(param1:Object = null)
      {
         super(NAME,param1);
      }
      
      public function get gemInfo() : Object
      {
         return data.matrix;
      }
      
      public function get luckily() : Object
      {
         return data.lucky;
      }
      
      public function get score() : Number
      {
         return data.score;
      }
      
      public function get surplusTimes() : int
      {
         return data.count;
      }
      
      public function get gemExp() : Number
      {
         return data.gemexp;
      }
      
      public function get gemMazeId() : int
      {
         return data.id;
      }
      
      public function get gemCream() : Number
      {
         return data.elite;
      }
      
      public function getGemIntegralInfo() : void
      {
         BabelTimeSocket.getInstance().regCallback(NetConst.RE_GEM_INTEGRAL_INFO,this.onGetIntegralInfo);
         BabelTimeSocket.getInstance().sendMessage(NetConst.CS_GEM_INTEGRAL_INFO,new SocketCallback(NetConst.RE_GEM_INTEGRAL_INFO));
      }
      
      private function onGetIntegralInfo(param1:SocketDataEvent) : void
      {
         BabelTimeSocket.getInstance().regCallback(NetConst.RE_GEM_INTEGRAL_INFO,this.onGetIntegralInfo);
         if(param1.data != "err")
         {
            setData(param1.data);
            MainData.getInstance().exitTipsData.gemmaxtixCount = data.count;
            sendNotification(NoticeConst.SC_GEM_INTEGRAL_INFO);
         }
      }
      
      public function explodeGem(param1:int, param2:String, param3:Number, param4:Number, param5:Point, param6:Number) : void
      {
         BabelTimeSocket.getInstance().regCallback(NetConst.RE_GEM_INTEGRAL_EXPLODE,this.onExplodeBack);
         BabelTimeSocket.getInstance().sendMessage(NetConst.CS_GEM_INTEGRAL_EXPLODE,new SocketCallback(NetConst.RE_GEM_INTEGRAL_EXPLODE,[param1,param3,param4,param5,param6]),param1,param2);
      }
      
      private function onExplodeBack(param1:SocketDataEvent) : void
      {
         var _loc2_:int = 0;
         var _loc3_:Number = NaN;
         var _loc4_:Number = NaN;
         var _loc5_:Point = null;
         var _loc6_:Number = NaN;
         var _loc7_:String = null;
         var _loc8_:Array = null;
         var _loc9_:GemExploreProxy = null;
         BabelTimeSocket.getInstance().regCallback(NetConst.RE_GEM_INTEGRAL_EXPLODE,this.onExplodeBack);
         if(param1.data != "err")
         {
            _loc2_ = int(param1.callbackParames[0]);
            _loc3_ = Number(param1.callbackParames[1]);
            _loc4_ = Number(param1.callbackParames[2]);
            _loc5_ = param1.callbackParames[3];
            _loc6_ = Number(param1.callbackParames[4]);
            _loc5_.x -= 30;
            _loc5_.y -= 30;
            _loc7_ = "";
            if(_loc6_ > 0)
            {
               _loc7_ = StringUtil.substitute(Globalization.getString("explore.128"),_loc3_,_loc4_,_loc6_);
            }
            else
            {
               _loc7_ = StringUtil.substitute(Globalization.getString("explore.114"),_loc3_,_loc4_);
            }
            sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":_loc7_,
               "textFormat":TextFormatLib.format_0x00FF00_14px,
               "point":_loc5_
            });
            --data.count;
            MainData.getInstance().exitTipsData.gemmaxtixCount = data.count;
            data.score = param1.data.score;
            data.gemexp = param1.data.gemexp;
            data.matrix = param1.data.newmatrix;
            data.elite = param1.data.elite;
            MainData.getInstance().userData.gem_exp = param1.data.gemexp;
            _loc8_ = ExploreUtil.getCostBySpace(data.id,_loc2_);
            MainData.getInstance().userData.belly_num = MainData.getInstance().userData.belly_num - _loc8_[0];
            MainData.getInstance().userData.gold_num = MainData.getInstance().userData.gold_num - _loc8_[1];
            _loc9_ = facade.retrieveProxy(GemExploreProxy.NAME) as GemExploreProxy;
            if(_loc9_)
            {
               _loc9_.gemIntegral = param1.data.score;
               _loc9_.gemCream = param1.data.elite;
            }
            sendNotification(NoticeConst.SC_GEM_INTEGRAL_EXPLODE);
         }
         else
         {
            sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":Globalization.getString("explore.87"),
               "textFormat":TextFormatLib.format_0x00FF00_14px
            });
         }
      }
      
      public function upgrade() : void
      {
         BabelTimeSocket.getInstance().regCallback(NetConst.RE_GEM_INTEGRAL_UPGRADE,this.onUpgradeBack);
         BabelTimeSocket.getInstance().sendMessage(NetConst.CS_GEM_INTEGRAL_UPGRADE,new SocketCallback(NetConst.RE_GEM_INTEGRAL_UPGRADE));
      }
      
      private function onUpgradeBack(param1:SocketDataEvent) : void
      {
         var _loc2_:GemExploreProxy = null;
         BabelTimeSocket.getInstance().removeCallback(NetConst.RE_GEM_INTEGRAL_UPGRADE,this.onUpgradeBack);
         if(param1.error == "ok")
         {
            data.id = param1.data.id;
            data.score = param1.data.score;
            data.gemexp = param1.data.gemexp;
            data.matrix = param1.data.newmatrix;
            data.gemcream = param1.data.elite;
            _loc2_ = facade.retrieveProxy(GemExploreProxy.NAME) as GemExploreProxy;
            if(_loc2_)
            {
               _loc2_.gemIntegral = param1.data.score;
               _loc2_.gemCream = param1.data.elite;
            }
            sendNotification(NoticeConst.SC_GEM_INTEGRAL_EXPLODE);
            sendNotification(NoticeConst.SC_GEM_INTEGRAL_UPGRADE);
         }
         else
         {
            sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":Globalization.getString("explore.87"),
               "textFormat":TextFormatLib.format_0x00FF00_14px
            });
         }
      }
   }
}

