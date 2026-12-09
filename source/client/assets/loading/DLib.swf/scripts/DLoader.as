package
{
   import flash.display.Loader;
   import flash.events.Event;
   import flash.events.EventDispatcher;
   import flash.events.IOErrorEvent;
   import flash.system.ApplicationDomain;
   import flash.system.LoaderContext;
   import flash.utils.ByteArray;
   import flash.utils.Endian;
   
   public class DLoader extends EventDispatcher
   {
      
      private var loader:Loader;
      
      public function DLoader()
      {
         super();
      }
      
      public function loadBytes(param1:ByteArray) : void
      {
         if(this.loader)
         {
            return;
         }
         var _loc2_:ByteArray = new ByteArray();
         _loc2_.writeBytes(param1);
         param1.clear();
         this.loader = new Loader();
         this.loader.contentLoaderInfo.addEventListener(Event.COMPLETE,this.completeHandler);
         this.loader.contentLoaderInfo.addEventListener(IOErrorEvent.IO_ERROR,this.ioErrorHandler);
         this.loader.loadBytes(_loc2_,new LoaderContext(false,ApplicationDomain.currentDomain));
      }
      
      private function completeHandler(param1:Event) : void
      {
         this.loader = null;
         this.dispatchEvent(new Event(Event.COMPLETE,false,false));
      }
      
      private function ioErrorHandler(param1:IOErrorEvent) : void
      {
         this.loader = null;
         this.dispatchEvent(new IOErrorEvent(IOErrorEvent.IO_ERROR,false,false,param1.text));
      }
      
      private function decrypt(param1:ByteArray, param2:int = 0) : void
      {
         param1.position = param2;
         param1.endian = Endian.LITTLE_ENDIAN;
         while(param1.position < param1.length - 1)
         {
            this.decryptTEA(param1);
         }
         param1.position = param2;
      }
      
      private function decryptTEA(param1:ByteArray, param2:Array = null) : void
      {
         if(param2 == null)
         {
            param2 = [46442,6543,54366,86788];
         }
         var _loc3_:uint = uint(2654042553);
         var _loc4_:uint = uint(_loc3_ << 4);
         var _loc5_:uint = param1.readUnsignedInt();
         var _loc6_:uint = param1.readUnsignedInt();
         var _loc7_:int = 0;
         while(_loc7_ < 16)
         {
            _loc6_ -= (_loc5_ << 4) + param2[2] ^ _loc5_ + _loc4_ ^ (_loc5_ >>> 5) + param2[3];
            _loc5_ -= (_loc6_ << 4) + param2[0] ^ _loc6_ + _loc4_ ^ (_loc6_ >>> 5) + param2[1];
            _loc4_ -= _loc3_;
            _loc7_++;
         }
         param1.position -= 8;
         param1.writeUnsignedInt(_loc5_);
         param1.writeUnsignedInt(_loc6_);
      }
      
      public function decryptBytes(param1:ByteArray, param2:int = 0) : ByteArray
      {
         return param1;
      }
   }
}

