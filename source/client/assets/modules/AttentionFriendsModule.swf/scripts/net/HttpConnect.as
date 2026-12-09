package net
{
   import events.HttpGetDataEvent;
   import flash.events.Event;
   import flash.events.EventDispatcher;
   import flash.events.IOErrorEvent;
   import flash.net.URLLoader;
   import flash.net.URLRequest;
   import flash.net.URLRequestMethod;
   import util.json.JSON;
   
   public class HttpConnect extends EventDispatcher
   {
      
      public static const renren:String = "http://interface.game.renren.com/restServer.php?method=Game.getFriendPlayGames&code=hzw";
      
      private var ldr:URLLoader;
      
      public function HttpConnect()
      {
         super();
      }
      
      public function doConnect(param1:String) : void
      {
         this.ldr = new URLLoader();
         this.ldr.addEventListener(Event.COMPLETE,this.completeHandler);
         this.ldr.addEventListener(Event.CLOSE,this.closeHandler);
         this.ldr.addEventListener(IOErrorEvent.IO_ERROR,this.ioerrorHandler);
         var _loc2_:URLRequest = new URLRequest(param1);
         _loc2_.method = URLRequestMethod.GET;
         this.ldr.load(_loc2_);
      }
      
      private function ioerrorHandler(param1:IOErrorEvent) : void
      {
      }
      
      private function closeHandler(param1:Event) : void
      {
      }
      
      private function completeHandler(param1:Event) : void
      {
         var _loc2_:Object = null;
         if(param1.target.data != "")
         {
            _loc2_ = util.json.JSON.decode(param1.target.data);
         }
         var _loc3_:String = "";
         var _loc4_:Array = [];
         if(Boolean(_loc2_) && !_loc2_.hasOwnProperty("result"))
         {
            _loc4_ = util.json.JSON.decode(param1.target.data);
         }
         _loc4_.push(util.json.JSON.decode("{\"user_name\":\"刘劲光 john\",\"user_img\":\"http://hdn.xnimg.cn/photos/hdn421/20110810/0920/tiny_BlUM_75182k019117.jpg\"}"));
         _loc4_.push(util.json.JSON.decode("{\"user_name\":\"许搏搏\",\"user_img\":\"http://hdn.xnimg.cn/photos/hdn321/20110314/2320/h_tiny_aTl2_752500015fd82f74.jpg\"}"));
         _loc4_.push(util.json.JSON.decode("{\"user_name\":\"吕金妍\",\"user_img\":\"http://hdn.xnimg.cn/photos/hdn121/20100406/1035/tiny_Bqlx_56863i019117.jpg\"}"));
         _loc4_.push(util.json.JSON.decode("{\"user_name\":\"刘璐\",\"user_img\":\"http://hdn.xnimg.cn/photos/hdn521/20111005/2050/tiny_95U3_128336o019117.jpg\"}"));
         _loc4_.push(util.json.JSON.decode("{\"user_name\":\"陈思伦\",\"user_img\":\"http://hdn.xnimg.cn/photos/hdn121/20110103/1520/h_tiny_60PM_35840001e0772f76.jpg\"}"));
         _loc4_.push(util.json.JSON.decode("{\"user_name\":\"张力\",\"user_img\":\"http://head.xiaonei.com/photos/album/44/72/46/200447246/min5_200447246.jpg\"}"));
         dispatchEvent(new HttpGetDataEvent(HttpGetDataEvent.HTTP_RESULTDATA,_loc4_));
      }
   }
}

