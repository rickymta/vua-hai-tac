package game.soundPlay
{
   import flash.events.Event;
   import flash.media.Sound;
   import flash.net.URLRequest;
   
   public class SoundLoader
   {
      
      public var sound:Sound;
      
      private var _completeFunction:Function;
      
      private var ur:URLRequest;
      
      private var isLoading:Boolean = false;
      
      public function SoundLoader()
      {
         super();
         this.ur = new URLRequest();
      }
      
      public function load(param1:String, param2:Function = null) : void
      {
         if(this.isLoading)
         {
            return;
         }
         this._completeFunction = param2;
         this.sound = new Sound();
         this.ur.url = param1;
         this.sound.load(this.ur);
         this.sound.addEventListener(Event.COMPLETE,this.onCompleteHandle);
         this.isLoading = true;
      }
      
      public function close() : void
      {
         this.sound.close();
         this.sound = null;
         this.isLoading = false;
         this._completeFunction = null;
      }
      
      private function onCompleteHandle(param1:Event) : void
      {
         if(this._completeFunction != null)
         {
            this._completeFunction();
         }
         this.isLoading = false;
      }
   }
}

