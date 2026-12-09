package game.soundPlay
{
   public class SoundLoaderManager
   {
      
      private var soundLibrary:SoundLibrary;
      
      private var soundLoaderVec:Vector.<SoundLoader>;
      
      private var soundLoadingVec:Vector.<SoundLoader>;
      
      public function SoundLoaderManager(param1:SoundLibrary)
      {
         super();
         this.soundLibrary = param1;
         this.soundLoaderVec = new Vector.<SoundLoader>();
         this.soundLoadingVec = new Vector.<SoundLoader>();
      }
      
      public function load(param1:String, param2:Function = null) : void
      {
         var sl:SoundLoader = null;
         var url:String = param1;
         var completeFunction:Function = param2;
         sl = this.getFreeLoader();
         this.soundLoadingVec.push(sl);
         sl.load(url,function():void
         {
            soundLoaderVec.push(sl);
            var _loc1_:uint = soundLoadingVec.length;
            var _loc2_:int = 0;
            while(_loc2_ < _loc1_)
            {
               if(soundLoadingVec[_loc2_] == sl)
               {
                  soundLoadingVec.splice(_loc2_,1);
                  break;
               }
               _loc2_++;
            }
            soundLibrary.add(url,sl.sound);
            completeFunction();
         });
      }
      
      public function closeLoad() : void
      {
         var _loc1_:SoundLoader = null;
         while(this.soundLoadingVec.length != 0)
         {
            _loc1_ = this.soundLoadingVec.pop();
            _loc1_.close();
         }
      }
      
      private function getFreeLoader() : SoundLoader
      {
         if(this.soundLoaderVec.length == 0)
         {
            this.soundLoaderVec.push(new SoundLoader());
         }
         return this.soundLoaderVec.pop();
      }
   }
}

