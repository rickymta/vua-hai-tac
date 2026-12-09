package train.compent
{
   import flash.display.Sprite;
   import flash.events.Event;
   import flash.utils.clearTimeout;
   import flash.utils.setTimeout;
   import mmo.utils.AutoLoadMovieClip;
   
   public class FlowerContainer extends Sprite
   {
      
      public static const imgKey:String = "TownFlowerEffect1";
      
      private static const radius:int = 100;
      
      private var mc:AutoLoadMovieClip;
      
      private var isStop:Boolean;
      
      private var maxInterval:int = 1500;
      
      private var timer:uint;
      
      private var playTime:int = -1;
      
      private var playClassKey:Array;
      
      public function FlowerContainer()
      {
         super();
      }
      
      public function start(param1:int = -1, param2:String = null) : void
      {
         this.isStop = false;
         this.playTime = param1;
         this.playClassKey = param2 == null ? [imgKey] : param2.split(",");
         this.begin();
      }
      
      public function begin() : void
      {
         this.removeMc();
         var _loc1_:int = Math.floor(Math.random() * 100000000) % this.maxInterval;
         this.timer = setTimeout(this.doBegin,_loc1_);
      }
      
      private function doBegin() : void
      {
         this.timer = 0;
         addChild(this.mc = new AutoLoadMovieClip());
         var _loc1_:int = Math.floor(Math.random() * 1000000) % radius * ((Math.floor(Math.random() * 10000) & 1) == 1 ? 1 : -1);
         var _loc2_:int = Math.floor(Math.random() * 1000000) % radius * ((Math.floor(Math.random() * 10000) & 1) == 1 ? 1 : -1);
         this.mc.x = _loc1_;
         this.mc.y = _loc2_;
         var _loc3_:String = this.playClassKey[Math.floor(Math.random() * 10000) % this.playClassKey.length];
         this.mc.setData(_loc3_,null);
         this.mc.addEventListener(AutoLoadMovieClip.event_playComplete,this.onEnd);
         this.mc.play();
      }
      
      public function stop(param1:Boolean = true) : void
      {
         this.isStop = true;
         if(param1)
         {
            this.removeMc();
         }
      }
      
      protected function onEnd(param1:Event) : void
      {
         this.removeMc();
         if(this.isStop)
         {
            return;
         }
         if(this.playTime != -1)
         {
            --this.playTime;
            if(this.playTime == 0)
            {
               return;
            }
         }
         this.begin();
      }
      
      private function removeMc() : void
      {
         if(!this.mc)
         {
            return;
         }
         this.mc.parent && this.mc.parent.removeChild(this.mc);
         this.mc.dispose();
         this.mc = null;
         if(this.timer > 0)
         {
            clearTimeout(this.timer);
         }
         this.timer = 0;
      }
   }
}

