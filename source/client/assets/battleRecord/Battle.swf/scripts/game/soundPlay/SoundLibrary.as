package game.soundPlay
{
   import flash.media.Sound;
   
   public class SoundLibrary
   {
      
      private var soundMap:Object;
      
      public function SoundLibrary()
      {
         super();
         this.soundMap = new Object();
      }
      
      public function get(param1:String) : Sound
      {
         return this.soundMap[param1] as Sound;
      }
      
      public function add(param1:String, param2:Sound) : void
      {
         this.soundMap[param1] = param2;
      }
      
      public function clear(param1:String) : void
      {
         this.soundMap[param1] = null;
         delete this.soundMap[param1];
      }
      
      public function clearAll() : void
      {
         var _loc1_:String = null;
         for(_loc1_ in this.soundMap)
         {
            this.clear(_loc1_);
         }
      }
   }
}

