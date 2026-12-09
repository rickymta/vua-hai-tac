package game.modules.bag.proxy
{
   import game.data.MainData;
   import game.items.framework.items.ItemFactory;
   import game.mvc.NoticeConst;
   import game.net.BabelTimeSocket;
   import game.net.NetConst;
   import game.net.SocketCallback;
   import game.net.SocketDataEvent;
   import org.puremvc.as3.patterns.proxy.Proxy;
   
   public class GrideInfoProxy extends Proxy
   {
      
      public static const NAME:String = "GrideInfoProxy";
      
      public function GrideInfoProxy(param1:String = null, param2:Object = null)
      {
         super(param1,param2);
      }
      
      public function freshGridInfo(param1:Object) : void
      {
         var data:Object = param1;
         BabelTimeSocket.getInstance().regCallback(NetConst.RE_BAG_GRIDINFO,function(param1:SocketDataEvent):void
         {
            var _loc4_:int = 0;
            BabelTimeSocket.getInstance().removeCallback(NetConst.RE_BAG_GRIDINFO,arguments.callee);
            var _loc3_:String = "fake";
            if(param1.error == "ok")
            {
               _loc3_ = "ok";
               _loc4_ = int((param1.callbackParames as Array)[0]);
               if(param1.data.length == 0)
               {
                  MainData.getInstance().bagData.setGridItem(_loc4_,null);
               }
               else
               {
                  MainData.getInstance().bagData.setGridItem(_loc4_,ItemFactory.creatItem(param1.data));
               }
            }
            sendNotification(NoticeConst.SC_GRIDINFO,_loc4_,_loc3_);
         });
         BabelTimeSocket.getInstance().sendMessage(NetConst.CS_BAG_GRIDINFO,new SocketCallback(NetConst.RE_BAG_GRIDINFO,[data]),data);
      }
   }
}

