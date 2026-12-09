package game.soundPlay
{
   import com.greensock.TweenMax;
   import com.greensock.plugins.*;
   import flash.media.SoundChannel;
   
   public class BGMSoundPlayer extends SoundPlayer
   {
      
      private var _onDuration:uint;
      
      private var _offDuration:uint;
      
      private var tms:TweenMax;
      
      private var tmc:TweenMax;
      
      public function BGMSoundPlayer(param1:uint = 3, param2:uint = 3)
      {
         super();
         this._onDuration = param1;
         this._offDuration = param2;
         TweenPlugin.activate([VolumePlugin]);
         addEventListener(SoundEvent.START_PLAY,this.onStartPlay);
      }
      
      private function onStartPlay(param1:SoundEvent) : void
      {
         if(volumeSwitch)
         {
            this.tms = TweenMax.from(param1.soundChannel,this._onDuration,{"volume":0});
         }
      }
      
      override public function play(param1:String, param2:Boolean = false, param3:uint = 2147483647) : void
      {
         this.stop();
         super.play(param1,true,param3);
      }
      
      override public function stop() : void
      {
         slm.closeLoad();
         var _loc1_:int = this.scPlayingVec.length - 1;
         var _loc2_:int = 0;
         while(_loc2_ < _loc1_)
         {
            this.stopChannel(scPlayingVec[_loc2_]);
            _loc2_++;
         }
         if(scPlayingVec.length > 0)
         {
            if(volumeSwitch)
            {
               this.easeClose(scPlayingVec[scPlayingVec.length - 1]);
            }
            else
            {
               this.stopChannel(scPlayingVec[scPlayingVec.length - 1]);
            }
         }
      }
      
      override public function set volumeSwitch(param1:Boolean) : void
      {
         super.volumeSwitch = param1;
         if(!param1)
         {
            if(this.tms)
            {
               this.tms.kill();
            }
            if(this.tmc)
            {
               this.tmc.kill();
            }
         }
      }
      
      private function easeClose(param1:SoundChannel) : void
      {
         var sc:SoundChannel = param1;
         TweenMax.to(sc,3,{
            "volume":0,
            "onComplete":function():void
            {
               stopChannel(sc);
            }
         });
      }
   }
}

