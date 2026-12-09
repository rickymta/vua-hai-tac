package copy.proxy
{
   import game.data.MainData;
   import game.mvc.AppFacade;
   import game.net.BabelTimeSocket;
   import game.net.NetConst;
   import game.net.SocketCallback;
   import game.net.SocketDataEvent;
   import game.xmlParsers.copy.CopyManager;
   import game.xmlParsers.copy.HeroCopy;
   import org.puremvc.as3.patterns.proxy.Proxy;
   
   public class HeroCopyChooserProxy extends Proxy
   {
      
      public static const NAME:String = "HeroCopyChooserProxy";
      
      public var copyName:String;
      
      public var heroName:String;
      
      private var _copyInfoProxy:HeroCopyInfoProxy = AppFacade.instance.retrieveProxy(HeroCopyInfoProxy.NAME) as HeroCopyInfoProxy;
      
      public function HeroCopyChooserProxy(param1:Object = null)
      {
         super(NAME,param1);
      }
      
      private function get socket() : BabelTimeSocket
      {
         return BabelTimeSocket.getInstance();
      }
      
      public function get currentHeroCopyID() : int
      {
         return MainData.getInstance().heroCopyData.currentCopyID;
      }
      
      public function set currentHeroCopyID(param1:int) : void
      {
         MainData.getInstance().heroCopyData.currentCopyID = param1;
      }
      
      public function get requiredHero() : int
      {
         return CopyManager.getHeroCopy(this.currentHeroCopyID).hidRequired;
      }
      
      public function get progress() : int
      {
         return data.progress;
      }
      
      public function getCurrentHeroCopy() : HeroCopy
      {
         return CopyManager.getHeroCopy(this.currentHeroCopyID);
      }
      
      public function getHeroCopyInfo() : void
      {
         this.socket.regCallback(NetConst.RE_HEROCOPY_GETHEROCOPYINFO,this.getHeroCopyInfoCallback);
         this.socket.sendMessage(NetConst.CS_HEROCOPY_GETHEROCOPYINFO,new SocketCallback(NetConst.RE_HEROCOPY_GETHEROCOPYINFO));
      }
      
      private function getHeroCopyInfoCallback(param1:SocketDataEvent) : void
      {
         this.socket.removeCallback(NetConst.RE_HEROCOPY_GETHEROCOPYINFO,this.getHeroCopyInfoCallback);
         setData(param1.data);
      }
   }
}

